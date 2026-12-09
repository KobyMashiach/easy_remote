import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/capabilities.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/devices_bloc.dart';

/// Shutters and blinds: open / stop / close as the cover supports them, and
/// a position slider when it can be set.
class CoverView extends StatefulWidget {
  final HaEntity entity;

  const CoverView({super.key, required this.entity});

  @override
  State<CoverView> createState() => _CoverViewState();
}

class _CoverViewState extends State<CoverView> {
  double? _position;

  void _call(String service, [Map<String, dynamic>? data]) {
    context.read<DevicesBloc>().add(
      DevicesEvent.callService(
        domain: 'cover',
        service: service,
        entityId: widget.entity.entityId,
        data: data,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final entity = widget.entity;
    final caps = CoverCapabilities.of(entity);
    final position =
        _position ??
        entity.numberAttribute('current_position') ??
        (entity.state == 'closed' ? 0 : 100);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.marginMobile),
      children: [
        const SizedBox(height: AppSpacing.md),
        Center(
          child: Container(
            width: 200,
            height: 220,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: const Color(0xFFDCEBFA),
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: AppColors.outline, width: 6),
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                height: 208 * (1 - position / 100),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFB9C0CA), Color(0xFF9AA1AB)],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Center(
          child: Text(
            t.cover.percentOpen(n: position.round()),
            style: AppTextStyles.title,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            if (caps.canOpen)
              Expanded(
                child: _Action(
                  icon: Icons.keyboard_arrow_up_rounded,
                  label: t.cover.open,
                  onTap: () => _call('open_cover'),
                ),
              ),
            if (caps.canStop) ...[
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _Action(
                  icon: Icons.stop_rounded,
                  label: t.cover.stop,
                  onTap: () => _call('stop_cover'),
                ),
              ),
            ],
            if (caps.canClose) ...[
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _Action(
                  icon: Icons.keyboard_arrow_down_rounded,
                  label: t.cover.close,
                  onTap: () => _call('close_cover'),
                ),
              ),
            ],
          ],
        ),
        if (caps.canSetPosition) ...[
          const SizedBox(height: AppSpacing.md),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.gutter,
                  ),
                  child: Row(
                    children: [
                      Text(t.cover.position, style: AppTextStyles.label),
                      const Spacer(),
                      Text('${position.round()}%', style: AppTextStyles.label),
                    ],
                  ),
                ),
                Slider(
                  value: position.clamp(0, 100).toDouble(),
                  max: 100,
                  divisions: 20,
                  label: '${position.round()}%',
                  onChanged: (v) => setState(() => _position = v),
                  onChangeEnd: (v) {
                    _call('set_cover_position', {'position': v.round()});
                    _position = null;
                  },
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _Action({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutter),
      child: Column(
        children: [
          Icon(icon, size: 32, color: AppColors.primary),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTextStyles.label),
        ],
      ),
    );
  }
}
