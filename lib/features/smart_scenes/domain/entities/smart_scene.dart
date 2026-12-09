import '../../../../core/utils/clock_time.dart';

enum SceneActionType {
  turnOn,
  turnOff,
  setClimate,
  setLight,
  setCover,
  onForDuration,
}

/// One step of a smart scene, carrying only the parameters its type uses.
class SceneAction {
  final String entityId;
  final SceneActionType type;
  final String? hvacMode;
  final double? temperature;
  final String? fanMode;
  final int? brightnessPct;
  final int? colorTempKelvin;
  final int? position;
  final int? durationMinutes;

  const SceneAction({
    required this.entityId,
    required this.type,
    this.hvacMode,
    this.temperature,
    this.fanMode,
    this.brightnessPct,
    this.colorTempKelvin,
    this.position,
    this.durationMinutes,
  });

  String get domain => entityId.split('.').first;
}

/// A time trigger: [time] on [weekdays] (1 = Monday … 7 = Sunday; empty =
/// every day).
class SceneTrigger {
  final ClockTime time;
  final Set<int> weekdays;

  const SceneTrigger({required this.time, this.weekdays = const {}});
}

class SmartScene {
  final String id;
  final String name;
  final SceneTrigger? trigger;
  final List<SceneAction> actions;
  final bool enabled;

  /// False for a scene made elsewhere (in the Smart Life app) that does
  /// something this app can't show: it can be run, not edited.
  final bool editable;

  /// Whether it can be run by hand (an automation only runs on its trigger).
  final bool runnable;

  const SmartScene({
    required this.id,
    required this.name,
    this.trigger,
    this.actions = const [],
    this.enabled = true,
    this.editable = true,
    this.runnable = true,
  });

  static String newId(DateTime now) =>
      'easyremote_scene_${now.microsecondsSinceEpoch.toRadixString(36)}';

  bool get isManual => trigger == null;

  SmartScene copyWith({
    String? name,
    SceneTrigger? trigger,
    bool clearTrigger = false,
    List<SceneAction>? actions,
    bool? enabled,
  }) => SmartScene(
    id: id,
    name: name ?? this.name,
    trigger: clearTrigger ? null : trigger ?? this.trigger,
    actions: actions ?? this.actions,
    enabled: enabled ?? this.enabled,
    editable: editable,
    runnable: runnable,
  );
}
