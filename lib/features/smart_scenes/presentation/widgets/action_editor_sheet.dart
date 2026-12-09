import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../devices/domain/entities/capabilities.dart';
import '../../../devices/domain/entities/ha_entity.dart';
import '../../../devices/presentation/widgets/device_status_text.dart';
import '../../domain/entities/smart_scene.dart';
import '../../domain/usecases/scene_action_capabilities.dart';
import 'scene_text.dart';

/// Asks what [entity] should do in the scene: first which action — only
/// the ones this device supports — then that action's parameters, drawn
/// from the device's own attributes. The result is sanitized before it is
/// returned, so nothing the device cannot do reaches the server.
Future<SceneAction?> showActionEditor(
  BuildContext context,
  HaEntity entity, {
  SceneAction? initial,
}) async {
  final caps = SceneActionCapabilities(entity);
  final types = caps.availableTypes;
  if (types.isEmpty) return null;
  final type =
      initial?.type ??
      (types.length == 1
          ? types.single
          : await showAppSheet<SceneActionType>(
              context,
              title: t.scenes.pickAction(name: entity.friendlyName),
              builder: (context) => ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.marginMobile,
                  0,
                  AppSpacing.marginMobile,
                  AppSpacing.lg,
                ),
                children: [
                  for (final type in types)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: AppCard(
                        onTap: () => Navigator.pop(context, type),
                        child: Text(
                          sceneActionTypeLabel(type),
                          style: AppTextStyles.label,
                        ),
                      ),
                    ),
                ],
              ),
            ));
  if (type == null || !context.mounted) return null;
  final needsParameters = switch (type) {
    SceneActionType.turnOn || SceneActionType.turnOff => false,
    SceneActionType.setCover => CoverCapabilities.of(entity).canSetPosition,
    _ => true,
  };
  if (!needsParameters) {
    return caps.sanitize(SceneAction(entityId: entity.entityId, type: type));
  }
  final action = await showAppSheet<SceneAction>(
    context,
    title: sceneActionTypeLabel(type),
    builder: (_) =>
        _ParameterEditor(entity: entity, type: type, initial: initial),
  );
  return action == null ? null : caps.sanitize(action);
}

class _ParameterEditor extends StatefulWidget {
  final HaEntity entity;
  final SceneActionType type;
  final SceneAction? initial;

  const _ParameterEditor({
    required this.entity,
    required this.type,
    this.initial,
  });

  @override
  State<_ParameterEditor> createState() => _ParameterEditorState();
}

class _ParameterEditorState extends State<_ParameterEditor> {
  late final _climate = ClimateCapabilities.of(widget.entity);
  late final _light = LightCapabilities.of(widget.entity);

  late String? _hvacMode =
      widget.initial?.hvacMode ??
      (_climate.selectableModes.isEmpty
          ? null
          : _climate.selectableModes.first);
  late double _temperature =
      widget.initial?.temperature ??
      _climate.clamp(widget.entity.numberAttribute('temperature') ?? 24);
  late String? _fanMode = widget.initial?.fanMode;
  late double _brightness = (widget.initial?.brightnessPct ?? 80).toDouble();
  late double? _kelvin = widget.initial?.colorTempKelvin?.toDouble();
  late double _position = (widget.initial?.position ?? 100).toDouble();
  late int _minutes = widget.initial?.durationMinutes ?? 60;

  SceneAction get _action => SceneAction(
    entityId: widget.entity.entityId,
    type: widget.type,
    hvacMode: _hvacMode,
    temperature: _climate.hasTargetTemperature ? _temperature : null,
    fanMode: _fanMode,
    brightnessPct: _light.brightness ? _brightness.round() : null,
    colorTempKelvin: _kelvin?.round(),
    position: _position.round(),
    durationMinutes: _minutes,
  );

  List<Widget> _climateControls() => [
    if (_climate.selectableModes.isNotEmpty) ...[
      SectionLabel(t.climate.mode),
      ChoicePills<String>(
        values: _climate.selectableModes,
        selected: {?_hvacMode},
        label: climateModeLabel,
        icon: DeviceVisuals.hvacIcon,
        color: DeviceVisuals.hvacColor,
        onTap: (m) => setState(() => _hvacMode = m),
      ),
    ],
    if (_climate.hasTargetTemperature) ...[
      SectionLabel(t.climate.target),
      Row(
        children: [
          IconButton.filledTonal(
            onPressed: _temperature > _climate.minTemp
                ? () => setState(
                    () => _temperature = _climate.clamp(
                      _temperature - _climate.step,
                    ),
                  )
                : null,
            icon: const Icon(Icons.remove_rounded),
          ),
          Expanded(
            child: Text(
              '${formatTemperature(_temperature)}°',
              textAlign: TextAlign.center,
              style: AppTextStyles.headline,
            ),
          ),
          IconButton.filledTonal(
            onPressed: _temperature < _climate.maxTemp
                ? () => setState(
                    () => _temperature = _climate.clamp(
                      _temperature + _climate.step,
                    ),
                  )
                : null,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    ],
    if (_climate.fanModes.isNotEmpty) ...[
      SectionLabel(t.climate.fan),
      ChoicePills<String?>(
        values: [null, ..._climate.fanModes],
        selected: {_fanMode},
        label: (m) => m == null ? t.scenes.keepCurrent : fanModeLabel(m),
        onTap: (m) => setState(() => _fanMode = m),
      ),
    ],
  ];

  List<Widget> _lightControls() => [
    if (_light.brightness) ...[
      SectionLabel(
        t.light.brightness,
        trailing: Text('${_brightness.round()}%'),
      ),
      Slider(
        value: _brightness,
        min: 1,
        max: 100,
        activeColor: AppColors.warning,
        onChanged: (v) => setState(() => _brightness = v),
      ),
    ],
    if (_light.colorTemp) ...[
      SectionLabel(
        t.light.colorTemp,
        trailing: Switch(
          value: _kelvin != null,
          onChanged: (v) => setState(
            () =>
                _kelvin = v ? (_light.minKelvin + _light.maxKelvin) / 2 : null,
          ),
        ),
      ),
      if (_kelvin != null)
        Slider(
          value: _kelvin!,
          min: _light.minKelvin.toDouble(),
          max: _light.maxKelvin.toDouble(),
          label: '${_kelvin!.round()}K',
          onChanged: (v) => setState(() => _kelvin = v),
        ),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        0,
        AppSpacing.marginMobile,
        AppSpacing.lg,
      ),
      children: [
        Text(widget.entity.friendlyName, style: AppTextStyles.bodySecondary),
        ...switch (widget.type) {
          SceneActionType.setClimate => _climateControls(),
          SceneActionType.setLight => _lightControls(),
          SceneActionType.setCover => [
            SectionLabel(
              t.cover.position,
              trailing: Text('${_position.round()}%'),
            ),
            Slider(
              value: _position,
              max: 100,
              divisions: 20,
              onChanged: (v) => setState(() => _position = v),
            ),
          ],
          SceneActionType.onForDuration => [
            SectionLabel(t.timers.duration),
            ChoicePills<int>(
              values: const [15, 30, 60, 90, 120],
              selected: {_minutes},
              label: (m) => t.common.minutesShort(n: m),
              onTap: (m) => setState(() => _minutes = m),
            ),
          ],
          _ => const <Widget>[],
        },
        const SizedBox(height: AppSpacing.md),
        FilledButton(
          onPressed: () => Navigator.pop(context, _action),
          child: Text(t.common.save),
        ),
      ],
    );
  }
}
