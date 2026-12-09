import '../utils/clock_time.dart';

/// The one-shot "turn this off at T" automation behind the boiler presets.
///
/// Its shape is mirrored byte for byte by the native widgets (see
/// docs/home_widgets_contract.md), so a preset started from the home screen
/// and one started in the app replace each other.
abstract class AutoOffAutomation {
  static String idFor(String entityId) =>
      'easyremote_autooff_${entityId.replaceAll('.', '_')}';

  static Map<String, dynamic> build({
    required String entityId,
    required DateTime now,
    required Duration duration,
  }) {
    final end = now.add(duration);
    return {
      'id': idFor(entityId),
      'alias': 'easyRemote · auto-off · $entityId',
      'description': 'Created by easyRemote',
      'mode': 'single',
      'triggers': [
        {'trigger': 'time', 'at': ClockTime.fromDateTime(end).hhmmss},
      ],
      'conditions': [
        {
          'condition': 'template',
          'value_template':
              "{{ now().strftime('%Y-%m-%d') == '${formatDate(end)}' }}",
        },
      ],
      'actions': [
        {
          'action': 'homeassistant.turn_off',
          'target': {'entity_id': entityId},
        },
      ],
      'variables': {
        'easyremote': {
          'kind': 'autoOff',
          'entity_id': entityId,
          'ends_at_ms': end.millisecondsSinceEpoch,
          'duration_ms': duration.inMilliseconds,
        },
      },
    };
  }
}

/// A running auto-off read back from the server.
class AutoOffState {
  final DateTime endsAt;
  final Duration duration;

  const AutoOffState({required this.endsAt, required this.duration});

  static AutoOffState? fromPayload(Map<String, dynamic>? payload) {
    if (payload == null || payload['kind'] != 'autoOff') return null;
    final ends = payload['ends_at_ms'];
    final duration = payload['duration_ms'];
    if (ends is! num || duration is! num) return null;
    return AutoOffState(
      endsAt: DateTime.fromMillisecondsSinceEpoch(ends.toInt()),
      duration: Duration(milliseconds: duration.toInt()),
    );
  }

  /// A countdown the device runs itself (Smart Life), published on the
  /// entity as `auto_off_ends_at_ms` / `auto_off_duration_ms` — whoever
  /// started it, this app or the Smart Life app.
  static AutoOffState? fromAttributes(Map<String, Object?> attributes) {
    final ends = attributes['auto_off_ends_at_ms'];
    final duration = attributes['auto_off_duration_ms'];
    if (ends is! num || duration is! num) return null;
    return AutoOffState(
      endsAt: DateTime.fromMillisecondsSinceEpoch(ends.toInt()),
      duration: Duration(milliseconds: duration.toInt()),
    );
  }

  Duration remaining(DateTime now) {
    final left = endsAt.difference(now);
    return left.isNegative ? Duration.zero : left;
  }

  double fraction(DateTime now) {
    if (duration.inMilliseconds <= 0) return 0;
    return (remaining(now).inMilliseconds / duration.inMilliseconds).clamp(
      0,
      1,
    );
  }
}
