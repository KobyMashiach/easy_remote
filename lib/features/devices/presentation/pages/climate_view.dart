import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../../core/widgets/section_label.dart';
import '../../domain/entities/capabilities.dart';
import '../../domain/entities/ha_entity.dart';
import '../bloc/devices_bloc.dart';
import '../widgets/device_status_text.dart';
import '../widgets/power_button.dart';
import '../widgets/radial_ring.dart';

/// The AC controller. Every control comes from the entity's own attributes:
/// modes from `hvac_modes`, the range from `min_temp`/`max_temp`, fan and
/// swing only when the feature bits say so.
class ClimateView extends StatefulWidget {
  final HaEntity entity;

  const ClimateView({super.key, required this.entity});

  @override
  State<ClimateView> createState() => _ClimateViewState();
}

class _ClimateViewState extends State<ClimateView> {
  double? _pendingTarget;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _call(String service, [Map<String, dynamic>? data]) {
    context.read<DevicesBloc>().add(
      DevicesEvent.callService(
        domain: 'climate',
        service: service,
        entityId: widget.entity.entityId,
        data: data,
      ),
    );
  }

  void _step(ClimateCapabilities caps, double current, int direction) {
    final next = caps.clamp(current + caps.step * direction);
    if (next == current) {
      HapticFeedback.heavyImpact();
      return;
    }
    HapticFeedback.selectionClick();
    setState(() => _pendingTarget = next);
    // Taps in quick succession send one command, with the final value.
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      _call('set_temperature', {'temperature': next});
    });
  }

  /// Turning the ring: the angle the finger sweeps around the centre moves
  /// the target, a full turn across the whole range. The command goes out
  /// once the finger lifts.
  double? _dragValue;

  void _dragStart(ClimateCapabilities caps, double current) {
    _debounce?.cancel();
    setState(() => _dragValue = current);
  }

  void _dragBy(ClimateCapabilities caps, double turns) {
    final raw = _dragValue;
    if (raw == null) return;
    final span = caps.maxTemp - caps.minTemp;
    final value = (raw + turns * span).clamp(caps.minTemp, caps.maxTemp);
    _dragValue = value.toDouble();
    final snapped = caps.clamp(
      caps.minTemp + ((value - caps.minTemp) / caps.step).round() * caps.step,
    );
    final shown =
        _pendingTarget ?? widget.entity.numberAttribute('temperature');
    if (snapped != shown) {
      HapticFeedback.selectionClick();
      setState(() => _pendingTarget = snapped);
    }
  }

  void _dragEnd() {
    if (!mounted) return;
    setState(() => _dragValue = null);
    final target = _pendingTarget;
    if (target != null &&
        target != widget.entity.numberAttribute('temperature')) {
      _call('set_temperature', {'temperature': target});
    }
  }

  void _power(ClimateCapabilities caps, bool on) {
    if (on) {
      _call('turn_off');
    } else if (caps.canTurnOn &&
        widget.entity.supports(ClimateFeature.turnOn)) {
      _call('turn_on');
    } else if (caps.selectableModes.isNotEmpty) {
      _call('set_hvac_mode', {'hvac_mode': caps.selectableModes.first});
    }
  }

  @override
  Widget build(BuildContext context) {
    final entity = widget.entity;
    final caps = ClimateCapabilities.of(entity);
    final on = entity.state != 'off' && entity.isAvailable;
    final serverTarget = entity.numberAttribute('temperature');
    if (_pendingTarget != null && serverTarget == _pendingTarget) {
      _pendingTarget = null;
    }
    final target = _pendingTarget ?? serverTarget ?? caps.minTemp;
    final currentTemp = entity.numberAttribute('current_temperature');
    final accent = on
        ? DeviceVisuals.hvacColor(entity.state)
        : AppColors.inkTertiary;
    final span = caps.maxTemp - caps.minTemp;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.base,
        AppSpacing.marginMobile,
        AppSpacing.xl,
      ),
      children: [
        if (!entity.isAvailable &&
            entity.attributes['tuya_category'] == 'infrared_ac') ...[
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.warning,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    t.backend.irMissing,
                    style: AppTextStyles.labelSm,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        Center(
          child: _TurnDial(
            enabled: on && caps.hasTargetTemperature && span > 0,
            onStart: () => _dragStart(caps, target),
            onTurn: (turns) => _dragBy(caps, turns),
            onEnd: _dragEnd,
            child: RadialRing(
              instant: _dragValue != null,
              knob: on && caps.hasTargetTemperature && span > 0,
              fraction: span <= 0 ? 1 : (target - caps.minTemp) / span,
              color: accent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(t.climate.target, style: AppTextStyles.bodySecondary),
                  if (caps.hasTargetTemperature)
                    Text(
                      '${formatTemperature(target)}°',
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.display.copyWith(
                        fontSize: 60,
                        color: on ? AppColors.ink : AppColors.inkTertiary,
                      ),
                    ),
                  if (currentTemp != null)
                    Text(
                      t.climate.current(value: formatTemperature(currentTemp)),
                      style: AppTextStyles.labelSm,
                    ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    climateModeLabel(entity.state),
                    style: AppTextStyles.label.copyWith(color: accent),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (caps.hasTargetTemperature)
              _StepButton(
                icon: Icons.remove_rounded,
                label: '−',
                onTap: on && target > caps.minTemp
                    ? () => _step(caps, target, -1)
                    : null,
              ),
            const SizedBox(width: AppSpacing.lg),
            PowerButton(
              on: on,
              accent: accent == AppColors.inkTertiary
                  ? AppColors.primary
                  : accent,
              semanticLabel: on ? t.common.off : t.common.on,
              onTap: entity.isAvailable ? () => _power(caps, on) : null,
            ),
            const SizedBox(width: AppSpacing.lg),
            if (caps.hasTargetTemperature)
              _StepButton(
                icon: Icons.add_rounded,
                label: '+',
                onTap: on && target < caps.maxTemp
                    ? () => _step(caps, target, 1)
                    : null,
              ),
          ],
        ),
        if (caps.selectableModes.isNotEmpty) ...[
          SectionLabel(t.climate.mode),
          ChoicePills<String>(
            values: caps.selectableModes,
            selected: {entity.state},
            label: climateModeLabel,
            icon: DeviceVisuals.hvacIcon,
            color: DeviceVisuals.hvacColor,
            onTap: (mode) => _call('set_hvac_mode', {'hvac_mode': mode}),
          ),
        ],
        if (caps.fanModes.isNotEmpty) ...[
          SectionLabel(t.climate.fan),
          ChoicePills<String>(
            values: caps.fanModes,
            selected: {?(entity.attributes['fan_mode'] as String?)},
            label: fanModeLabel,
            onTap: (mode) => _call('set_fan_mode', {'fan_mode': mode}),
          ),
        ],
        if (caps.swingModes.isNotEmpty) ...[
          SectionLabel(t.climate.swing),
          ChoicePills<String>(
            values: caps.swingModes,
            selected: {?(entity.attributes['swing_mode'] as String?)},
            label: (m) => m,
            onTap: (mode) => _call('set_swing_mode', {'swing_mode': mode}),
          ),
        ],
        if (caps.presetModes.isNotEmpty) ...[
          SectionLabel(t.climate.preset),
          ChoicePills<String>(
            values: caps.presetModes,
            selected: {?(entity.attributes['preset_mode'] as String?)},
            label: (m) => m,
            onTap: (mode) => _call('set_preset_mode', {'preset_mode': mode}),
          ),
        ],
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _StepButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: IconButton.filledTonal(
        iconSize: 28,
        style: IconButton.styleFrom(
          minimumSize: const Size.square(56),
          backgroundColor: AppColors.surface,
        ),
        onPressed: onTap,
        icon: Icon(icon),
      ),
    );
  }
}

/// Reports how far a finger turns around the centre of [child], in turns
/// (clockwise positive). It claims the touch at once, so the page does not
/// scroll while the ring is being turned.
class _TurnDial extends StatelessWidget {
  final bool enabled;
  final VoidCallback onStart;
  final ValueChanged<double> onTurn;
  final VoidCallback onEnd;
  final Widget child;

  const _TurnDial({
    required this.enabled,
    required this.onStart,
    required this.onTurn,
    required this.onEnd,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return RawGestureDetector(
      gestures: {
        ImmediateMultiDragGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<
              ImmediateMultiDragGestureRecognizer
            >(
              ImmediateMultiDragGestureRecognizer.new,
              (recognizer) => recognizer.onStart = (position) {
                final box = context.findRenderObject()! as RenderBox;
                onStart();
                return _TurnDrag(box, position, onTurn, onEnd);
              },
            ),
      },
      child: child,
    );
  }
}

class _TurnDrag extends Drag {
  final RenderBox box;
  final ValueChanged<double> onTurn;
  final VoidCallback onEnd;
  double _angle;

  _TurnDrag(this.box, Offset start, this.onTurn, this.onEnd)
    : _angle = _angleOf(box, start);

  static double _angleOf(RenderBox box, Offset global) {
    final local = box.globalToLocal(global) - box.size.center(Offset.zero);
    return math.atan2(local.dy, local.dx);
  }

  @override
  void update(DragUpdateDetails details) {
    final angle = _angleOf(box, details.globalPosition);
    var delta = angle - _angle;
    if (delta > math.pi) delta -= 2 * math.pi;
    if (delta < -math.pi) delta += 2 * math.pi;
    _angle = angle;
    onTurn(delta / (2 * math.pi));
  }

  @override
  void end(DragEndDetails details) => onEnd();

  @override
  void cancel() => onEnd();
}
