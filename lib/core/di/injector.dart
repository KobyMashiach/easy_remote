import '../home_assistant/automation_api.dart';
import '../network/ha_websocket_client.dart';
import '../network/http_calls.dart';
import '../network/url_resolver.dart';
import '../tuya/tuya_api.dart';
import '../tuya/tuya_home.dart';

/// Long-lived services shared by every feature: one websocket, one REST
/// client, one URL resolver deciding between the LAN and remote addresses.
class Injector {
  static final Injector _instance = Injector._internal();
  factory Injector() => _instance;
  Injector._internal();

  bool _initialized = false;
  late UrlResolver urlResolver;
  late HaWebSocketClient webSocket;
  late HttpCalls http;
  late AutomationApi automations;
  late TuyaHome tuya;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    urlResolver = UrlResolver();
    webSocket = HaWebSocketClient(resolver: urlResolver);
    http = HttpCalls(resolver: urlResolver);
    automations = AutomationApi(http);
    tuya = TuyaHome(api: TuyaApi());
  }
}
