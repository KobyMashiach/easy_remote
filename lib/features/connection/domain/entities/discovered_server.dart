/// A Home Assistant server found on the home network.
class DiscoveredServer {
  final String name;
  final String baseUrl;
  final String? version;

  const DiscoveredServer({
    required this.name,
    required this.baseUrl,
    this.version,
  });
}
