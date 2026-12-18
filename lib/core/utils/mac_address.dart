/// Normalises a MAC address to `AA:BB:CC:DD:EE:FF`. Accepts `:`, `-`, `.` or
/// no separators at all; null when [input] is not twelve hex digits.
String? normalizeMac(String input) {
  final hex = input.replaceAll(RegExp(r'[\s:.\-]'), '').toUpperCase();
  if (!RegExp(r'^[0-9A-F]{12}$').hasMatch(hex)) return null;
  return [for (var i = 0; i < 12; i += 2) hex.substring(i, i + 2)].join(':');
}
