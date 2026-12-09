/// A sensor reading as the user should read it: current always in amperes
/// and power in watts, whatever unit the device reports in.
String formatElectrical(String state, String? unit) {
  final value = double.tryParse(state);
  if (value == null) return '$state ${unit ?? ''}'.trim();
  switch (unit) {
    case 'mA':
      return '${_trim(value / 1000, 3)} A';
    case 'A':
      return '${_trim(value, 3)} A';
    case 'kW':
      return '${_trim(value * 1000, 1)} W';
    case 'W':
      return '${_trim(value, 1)} W';
    default:
      return '${_trim(value, 3)} ${unit ?? ''}'.trim();
  }
}

/// [value] with at most [digits] decimals and no trailing zeros.
String _trim(double value, int digits) {
  final fixed = value.toStringAsFixed(digits);
  if (!fixed.contains('.')) return fixed;
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}
