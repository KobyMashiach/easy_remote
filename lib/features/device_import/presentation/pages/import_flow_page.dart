import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../dashboard/data/models/room_model.dart';
import '../../../dashboard/presentation/bloc/dashboard_bloc.dart'
    show DashboardBloc, DashboardEvent;
import '../../../devices/domain/entities/ha_entity.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc, DevicesEvent, DevicesStateX;
import '../../../devices/presentation/widgets/device_status_text.dart';
import '../../domain/entities/config_flow_step.dart';
import '../../domain/entities/import_source.dart';
import '../bloc/device_import_bloc.dart';
import '../widgets/import_texts.dart';

/// Runs one import end to end: the source's instructions, the server's
/// setup steps rendered from its own schema (text fields, choices, Tuya's
/// QR code), and finally the new devices, ready to pin to the dashboard.
class ImportFlowPage extends StatelessWidget {
  final ImportSource source;

  const ImportFlowPage({super.key, required this.source});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DeviceImportBloc.fromContext(context, source)
            ..add(const DeviceImportEvent.init()),
      child: Builder(
        builder: (context) => PopScope(
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) {
              context.read<DeviceImportBloc>().add(
                const DeviceImportEvent.cancel(),
              );
            }
          },
          child: Scaffold(
            appBar: AppBar(title: Text(importSourceTitle(source))),
            body: BlocBuilder<DeviceImportBloc, DeviceImportState>(
              builder: (context, state) => ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.marginMobile,
                  0,
                  AppSpacing.marginMobile,
                  AppSpacing.xl,
                ),
                children: [
                  if (state is! Done) ...[
                    _Instructions(source: source),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  switch (state) {
                    Initial() ||
                    Loading() => _Busy(text: t.deviceImport.working),
                    Detecting() => _Busy(text: t.deviceImport.detecting),
                    Done(:final newDevices) => _Result(devices: newDevices),
                    Aborted(:final reason) => EmptyState(
                      icon: Icons.info_outline_rounded,
                      title: flowAbortText(reason),
                    ),
                    ErrorMessage(:final error) => _ErrorView(
                      source: source,
                      error: error,
                    ),
                    StepShown(:final step) =>
                      step == null
                          ? _MatterCodeForm()
                          : _FlowStepForm(step: step),
                  },
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Instructions extends StatelessWidget {
  final ImportSource source;

  const _Instructions({required this.source});

  @override
  Widget build(BuildContext context) {
    final steps = importSourceSteps(source);
    return AppCard(
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i == steps.length - 1 ? 0 : AppSpacing.sm,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      '${i + 1}',
                      style: AppTextStyles.labelSm.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(steps[i], style: AppTextStyles.body)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Busy extends StatelessWidget {
  final String text;

  const _Busy({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: AppSpacing.gutter),
          Text(
            text,
            style: AppTextStyles.bodySecondary,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final ImportSource source;
  final String error;

  const _ErrorView({required this.source, required this.error});

  @override
  Widget build(BuildContext context) {
    final missing = error.contains('integration_not_found');
    return EmptyState(
      icon: Icons.error_outline_rounded,
      title: missing
          ? t.deviceImport.aborts.integration_missing
          : t.common.error(message: error),
      subtitle: source.usesMatterCode ? t.deviceImport.matterMissing : null,
      action: FilledButton(
        style: FilledButton.styleFrom(minimumSize: const Size(160, 48)),
        onPressed: () => context.read<DeviceImportBloc>().add(
          const DeviceImportEvent.init(),
        ),
        child: Text(t.common.retry),
      ),
    );
  }
}

/// Google Home / Apple Home: paste the Matter pairing code the other app
/// generated for sharing.
class _MatterCodeForm extends StatefulWidget {
  @override
  State<_MatterCodeForm> createState() => _MatterCodeFormState();
}

class _MatterCodeFormState extends State<_MatterCodeForm> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.deviceImport.matterCode, style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.base),
        TextField(
          controller: _code,
          keyboardType: TextInputType.number,
          textDirection: TextDirection.ltr,
          decoration: InputDecoration(
            hintText: t.deviceImport.matterCodeHint,
            suffixIcon: IconButton(
              icon: const Icon(Icons.content_paste_rounded),
              onPressed: () async {
                final data = await Clipboard.getData(Clipboard.kTextPlain);
                if (data?.text != null) _code.text = data!.text!.trim();
              },
            ),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpacing.md),
        FilledButton(
          onPressed: _code.text.trim().isEmpty
              ? null
              : () => context.read<DeviceImportBloc>().add(
                  DeviceImportEvent.shareMatterCode(_code.text),
                ),
          child: Text(t.deviceImport.kContinue),
        ),
      ],
    );
  }
}

/// One server-defined setup step, drawn from its data schema.
class _FlowStepForm extends StatefulWidget {
  final ConfigFlowStep step;

  const _FlowStepForm({required this.step});

  @override
  State<_FlowStepForm> createState() => _FlowStepFormState();
}

class _FlowStepFormState extends State<_FlowStepForm> {
  final Map<String, Object?> _values = {};
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _reset();
  }

  @override
  void didUpdateWidget(_FlowStepForm old) {
    super.didUpdateWidget(old);
    if (old.step.stepId != widget.step.stepId) _reset();
  }

  void _reset() {
    _values.clear();
    for (final field in widget.step.fields.where((f) => f.isInput)) {
      _values[field.name] =
          field.defaultValue ??
          (field.type == FlowFieldType.select && field.options.isNotEmpty
              ? field.options.first.value
              : null);
      if (field.type == FlowFieldType.text ||
          field.type == FlowFieldType.number) {
        _controllers.putIfAbsent(field.name, TextEditingController.new).text =
            field.defaultValue?.toString() ?? '';
      }
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Map<String, dynamic> get _data {
    final data = <String, dynamic>{};
    for (final field in widget.step.fields.where((f) => f.isInput)) {
      final value = switch (field.type) {
        FlowFieldType.text => _controllers[field.name]!.text.trim(),
        FlowFieldType.number => num.tryParse(
          _controllers[field.name]!.text.trim(),
        ),
        _ => _values[field.name],
      };
      if (value != null && value != '') data[field.name] = value;
    }
    return data;
  }

  bool get _complete => widget.step.fields
      .where((f) => f.isInput && f.required)
      .every((f) => _data.containsKey(f.name));

  @override
  Widget build(BuildContext context) {
    final step = widget.step;
    final bloc = context.read<DeviceImportBloc>();
    final hasQr = step.fields.any((f) => f.type == FlowFieldType.qrCode);

    if (step.type == FlowStepType.menu) {
      return Column(
        children: [
          for (final option in step.menuOptions)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                onTap: () => bloc.add(
                  DeviceImportEvent.submit({'next_step_id': option}),
                ),
                child: Text(
                  option.replaceAll('_', ' '),
                  style: AppTextStyles.label,
                ),
              ),
            ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final error in step.errors.values)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  color: AppColors.danger,
                  size: 18,
                ),
                const SizedBox(width: AppSpacing.base),
                Expanded(
                  child: Text(
                    flowErrorText(error),
                    style: AppTextStyles.bodySecondary.copyWith(
                      color: AppColors.danger,
                    ),
                  ),
                ),
              ],
            ),
          ),
        for (final field in step.fields) ...[
          switch (field.type) {
            FlowFieldType.qrCode when field.qrData != null => Center(
              child: AppCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: QrImageView(
                  data: field.qrData!,
                  size: 240,
                  errorCorrectionLevel: QrErrorCorrectLevel.Q,
                ),
              ),
            ),
            FlowFieldType.text || FlowFieldType.number => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(flowFieldLabel(field.name), style: AppTextStyles.label),
                const SizedBox(height: AppSpacing.base),
                TextField(
                  controller: _controllers[field.name],
                  textDirection: TextDirection.ltr,
                  keyboardType: field.type == FlowFieldType.number
                      ? TextInputType.number
                      : null,
                  onChanged: (_) => setState(() {}),
                ),
              ],
            ),
            FlowFieldType.boolean => SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                flowFieldLabel(field.name),
                style: AppTextStyles.label,
              ),
              value: _values[field.name] == true,
              onChanged: (v) => setState(() => _values[field.name] = v),
            ),
            FlowFieldType.select => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(flowFieldLabel(field.name), style: AppTextStyles.label),
                const SizedBox(height: AppSpacing.base),
                RadioGroup<String>(
                  groupValue: _values[field.name] as String?,
                  onChanged: (v) => setState(() => _values[field.name] = v),
                  child: Column(
                    children: [
                      for (final option in field.options)
                        RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          value: option.value,
                          title: Text(option.label),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            _ => const SizedBox.shrink(),
          },
          const SizedBox(height: AppSpacing.gutter),
        ],
        FilledButton(
          onPressed: _complete
              ? () => bloc.add(DeviceImportEvent.submit(_data))
              : null,
          child: Text(
            hasQr ? t.deviceImport.scanned : t.deviceImport.kContinue,
          ),
        ),
      ],
    );
  }
}

/// What the import brought in, each ticked by default, to pin to the room
/// the dashboard is showing.
class _Result extends StatefulWidget {
  final List<HaEntity> devices;

  const _Result({required this.devices});

  @override
  State<_Result> createState() => _ResultState();
}

class _ResultState extends State<_Result> {
  late final Set<String> _selected = {
    for (final d in widget.devices) d.entityId,
  };

  @override
  void initState() {
    super.initState();
    context.read<DevicesBloc>().add(const DevicesEvent.refresh());
  }

  @override
  Widget build(BuildContext context) {
    if (widget.devices.isEmpty) {
      return EmptyState(
        icon: Icons.check_circle_outline_rounded,
        title: t.deviceImport.noneFound,
      );
    }
    final dashboard = context.read<DashboardBloc>();
    final room = dashboard.state.rooms
        .where((r) => r.id == dashboard.state.selectedRoomId)
        .firstOrNull;
    final roomName = room == null || room.id == RoomModel.favoritesId
        ? t.dashboard.favorites
        : room.name;
    final devices = context.watch<DevicesBloc>().state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          t.deviceImport.foundTitle(n: widget.devices.length),
          style: AppTextStyles.title,
        ),
        const SizedBox(height: AppSpacing.sm),
        for (final entity in widget.devices)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _selected.contains(entity.entityId),
            onChanged: (v) => setState(() {
              if (v == true) {
                _selected.add(entity.entityId);
              } else {
                _selected.remove(entity.entityId);
              }
            }),
            secondary: Icon(
              DeviceVisuals.icon(devices.kindOf(entity.entityId)),
              color: DeviceVisuals.accent(devices.kindOf(entity.entityId)),
            ),
            title: Text(entity.friendlyName, style: AppTextStyles.label),
            subtitle: Text(
              deviceKindLabel(devices.kindOf(entity.entityId)),
              style: AppTextStyles.labelSm,
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        FilledButton(
          onPressed: _selected.isEmpty
              ? null
              : () {
                  for (final id in _selected) {
                    dashboard.add(
                      DashboardEvent.addCard(
                        roomId: dashboard.state.selectedRoomId,
                        entityId: id,
                        isHub: id.startsWith('remote.'),
                      ),
                    );
                  }
                  showAppSnack(context, t.deviceImport.added);
                  Navigator.of(context)
                    ..pop()
                    ..pop();
                },
          child: Text(t.deviceImport.addToDashboard(room: roomName)),
        ),
      ],
    );
  }
}
