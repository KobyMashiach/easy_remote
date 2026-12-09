import '../errors/app_exception.dart';
import '../network/http_calls.dart';

/// Home Assistant's automation config API — what every easyRemote timer,
/// scene and auto-off lives in, so it runs on the server even when the
/// phone is off. Saving through it makes HA reload automations itself.
class AutomationApi {
  final HttpCalls http;

  const AutomationApi(this.http);

  static const prefix = 'easyremote_';

  Future<void> save(Map<String, dynamic> config) async {
    final id = config['id'] as String;
    final response = await http.post(
      '/api/config/automation/config/$id',
      data: config,
    );
    if (response == null || (response.statusCode ?? 500) >= 400) {
      throw AppException(
        AppErrorType.serverError,
        message: 'save $id: ${response?.statusCode} ${response?.data}',
      );
    }
  }

  Future<Map<String, dynamic>?> get(String id) async {
    final response = await http.get('/api/config/automation/config/$id');
    if (response?.statusCode != 200 || response?.data is! Map) return null;
    return Map<String, dynamic>.from(response!.data as Map);
  }

  Future<void> delete(String id) async {
    await http.delete('/api/config/automation/config/$id');
  }

  /// The automations easyRemote created, optionally only those whose id
  /// starts with [prefix] + [kind].
  Future<List<OwnedAutomation>> listOwned({String kind = ''}) async {
    final response = await http.get('/api/states');
    final states = response?.data;
    if (states is! List) {
      throw const AppException(AppErrorType.invalidResponse);
    }
    final owned = <OwnedAutomation>[];
    for (final state in states.whereType<Map>()) {
      final entityId = '${state['entity_id']}';
      if (!entityId.startsWith('automation.')) continue;
      final id = (state['attributes'] as Map?)?['id'];
      if (id is String && id.startsWith('$prefix$kind')) {
        owned.add(
          OwnedAutomation(
            id: id,
            entityId: entityId,
            enabled: state['state'] == 'on',
          ),
        );
      }
    }
    return owned;
  }

  Future<void> setEnabled(String automationEntityId, bool enabled) async {
    await http.post(
      '/api/services/automation/${enabled ? 'turn_on' : 'turn_off'}',
      data: {'entity_id': automationEntityId},
    );
  }

  Future<void> trigger(String automationEntityId) async {
    await http.post(
      '/api/services/automation/trigger',
      data: {'entity_id': automationEntityId, 'skip_condition': true},
    );
  }

  /// Reads back the `variables.easyremote` payload a config was saved with.
  static Map<String, dynamic>? payloadOf(Map<String, dynamic> config) {
    final variables = config['variables'];
    if (variables is! Map) return null;
    final payload = variables['easyremote'];
    return payload is Map ? Map<String, dynamic>.from(payload) : null;
  }
}

class OwnedAutomation {
  final String id;
  final String entityId;
  final bool enabled;

  const OwnedAutomation({
    required this.id,
    required this.entityId,
    required this.enabled,
  });
}
