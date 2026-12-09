import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/weekday_picker.dart';
import '../../../devices/presentation/widgets/device_status_text.dart';
import '../../domain/entities/smart_scene.dart';

String sceneTriggerText(SmartScene scene) {
  final trigger = scene.trigger;
  if (trigger == null) return t.scenes.manualTrigger;
  final days = trigger.weekdays.isEmpty || trigger.weekdays.length == 7
      ? t.timers.everyDay
      : [
          for (final d in const [7, 1, 2, 3, 4, 5, 6])
            if (trigger.weekdays.contains(d)) WeekdayPicker.label(d),
        ].join(' ');
  return '${trigger.time.hhmm} · $days';
}

String sceneActionTypeLabel(SceneActionType type) => switch (type) {
  SceneActionType.turnOn => t.scenes.types.turnOn,
  SceneActionType.turnOff => t.scenes.types.turnOff,
  SceneActionType.setClimate => t.scenes.types.setClimate,
  SceneActionType.setLight => t.scenes.types.setLight,
  SceneActionType.setCover => t.scenes.types.setCover,
  SceneActionType.onForDuration => t.scenes.types.onForDuration,
};

String sceneActionDetail(SceneAction a) => switch (a.type) {
  SceneActionType.setClimate => [
    if (a.hvacMode != null) climateModeLabel(a.hvacMode!),
    if (a.temperature != null) '${formatTemperature(a.temperature!)}°',
    if (a.fanMode != null) fanModeLabel(a.fanMode!),
  ].join(' · '),
  SceneActionType.setLight => [
    if (a.brightnessPct != null)
      t.scenes.summary.brightness(n: a.brightnessPct!),
    if (a.colorTempKelvin != null) '${a.colorTempKelvin}K',
  ].join(' · '),
  SceneActionType.setCover =>
    a.position == null
        ? t.cover.open
        : t.scenes.summary.position(n: a.position!),
  SceneActionType.onForDuration => t.scenes.summary.duration(
    n: a.durationMinutes ?? 0,
  ),
  _ => '',
};
