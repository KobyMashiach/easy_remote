/// Where the Home Assistant server lives and how to authenticate with it.
/// [baseUrls] are tried in order: the local address first, then the
/// remote one (Tailscale / Cloudflare tunnel).
class HaCredentials {
  final List<String> baseUrls;
  final String token;

  const HaCredentials({required this.baseUrls, required this.token});

  bool get isValid => baseUrls.isNotEmpty && token.isNotEmpty;

  static String normalize(String url) {
    var value = url.trim();
    if (value.isEmpty) return value;
    if (!value.startsWith(RegExp('https?://'))) value = 'http://$value';
    while (value.endsWith('/')) {
      value = value.substring(0, value.length - 1);
    }
    return value;
  }

  static String websocketUrl(String baseUrl) {
    final uri = Uri.parse(baseUrl);
    final scheme = uri.scheme == 'https' ? 'wss' : 'ws';
    return uri
        .replace(scheme: scheme, path: '${uri.path}/api/websocket')
        .toString();
  }
}
