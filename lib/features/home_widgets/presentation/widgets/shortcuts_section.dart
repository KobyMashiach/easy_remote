import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/mac_address.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/section_label.dart';
import '../../domain/entities/widget_shortcuts_entity.dart';
import '../../domain/repositories/home_widgets_repository.dart';
import '../../domain/usecases/get_widget_shortcuts_usecase.dart';
import '../../domain/usecases/save_tami4_token_usecase.dart';
import '../../domain/usecases/save_tv_mac_usecase.dart';

/// Sets up the 1x1 quick-button widgets (Tami4 Edge boil, TV on). They work
/// straight from the phone, whichever home backend is in use.
class ShortcutsSection extends StatefulWidget {
  const ShortcutsSection({super.key});

  @override
  State<ShortcutsSection> createState() => _ShortcutsSectionState();
}

class _ShortcutsSectionState extends State<ShortcutsSection> {
  late final _repository = context.read<HomeWidgetsRepository>();
  WidgetShortcutsEntity _shortcuts = const WidgetShortcutsEntity();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final shortcuts = await GetWidgetShortcutsUseCase(_repository)();
    if (mounted) setState(() => _shortcuts = shortcuts);
  }

  Future<void> _editTami4() async {
    final result = await _showValueSheet(
      context,
      title: t.widgets.tami4,
      label: t.widgets.tami4Token,
      note: t.widgets.tami4TokenNote,
      canRemove: _shortcuts.tami4Configured,
      parse: (text) {
        final token = text.trim().replaceAll(RegExp(r'''^["']|["']$'''), '');
        return token.isEmpty ? null : token;
      },
      invalid: t.widgets.valueRequired,
    );
    if (result == null) return;
    await SaveTami4TokenUseCase(_repository)(result.value);
    await _saved();
  }

  Future<void> _editTv() async {
    final result = await _showValueSheet(
      context,
      title: t.widgets.tv,
      label: t.widgets.tvMac,
      hint: 'AA:BB:CC:DD:EE:FF',
      note: t.widgets.tvMacNote,
      initial: _shortcuts.tvMac ?? '',
      canRemove: _shortcuts.tvMac != null,
      parse: normalizeMac,
      invalid: t.widgets.tvMacInvalid,
    );
    if (result == null) return;
    await SaveTvMacUseCase(_repository)(result.value);
    await _saved();
  }

  Future<void> _saved() async {
    await _load();
    if (mounted) showAppSnack(context, t.widgets.synced);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(t.widgets.shortcuts),
        Text(t.widgets.shortcutsHint, style: AppTextStyles.labelSm),
        const SizedBox(height: AppSpacing.sm),
        _ShortcutCard(
          icon: Icons.water_drop_rounded,
          title: t.widgets.tami4,
          subtitle: t.widgets.tami4Hint,
          status: _shortcuts.tami4Configured
              ? t.widgets.configured
              : t.widgets.notConfigured,
          onTap: _editTami4,
        ),
        const SizedBox(height: AppSpacing.sm),
        _ShortcutCard(
          icon: Icons.tv_rounded,
          title: t.widgets.tv,
          subtitle: t.widgets.tvHint,
          status: _shortcuts.tvMac ?? t.widgets.notConfigured,
          onTap: _editTv,
        ),
      ],
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String status;
  final VoidCallback onTap;

  const _ShortcutCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.title.copyWith(fontSize: 16)),
                Text(subtitle, style: AppTextStyles.labelSm),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            status,
            style: AppTextStyles.labelSm,
            textDirection: TextDirection.ltr,
          ),
        ],
      ),
    );
  }
}

const ({String? value}) _removed = (value: null);

/// Asks for one value. Null when cancelled; otherwise the parsed value, or a
/// null value when the user chose to remove it.
Future<({String? value})?> _showValueSheet(
  BuildContext context, {
  required String title,
  required String label,
  required String note,
  required String? Function(String text) parse,
  required String invalid,
  required bool canRemove,
  String? hint,
  String initial = '',
}) => showAppSheet<({String? value})>(
  context,
  title: title,
  builder: (context) => _ValueForm(
    label: label,
    hint: hint,
    note: note,
    initial: initial,
    parse: parse,
    invalid: invalid,
    canRemove: canRemove,
  ),
);

class _ValueForm extends StatefulWidget {
  final String label;
  final String? hint;
  final String note;
  final String initial;
  final String? Function(String text) parse;
  final String invalid;
  final bool canRemove;

  const _ValueForm({
    required this.label,
    required this.hint,
    required this.note,
    required this.initial,
    required this.parse,
    required this.invalid,
    required this.canRemove,
  });

  @override
  State<_ValueForm> createState() => _ValueFormState();
}

class _ValueFormState extends State<_ValueForm> {
  late final _controller = TextEditingController(text: widget.initial);
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final value = widget.parse(_controller.text);
    if (value == null) {
      setState(() => _error = widget.invalid);
      return;
    }
    Navigator.pop(context, (value: value));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        0,
        AppSpacing.marginMobile,
        AppSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            autocorrect: false,
            enableSuggestions: false,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: widget.label,
              hintText: widget.hint,
              errorText: _error,
            ),
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(widget.note, style: AppTextStyles.bodySecondary),
          const SizedBox(height: AppSpacing.md),
          FilledButton(onPressed: _save, child: Text(t.common.save)),
          if (widget.canRemove)
            TextButton(
              onPressed: () => Navigator.pop(context, _removed),
              child: Text(t.common.delete),
            ),
        ],
      ),
    );
  }
}
