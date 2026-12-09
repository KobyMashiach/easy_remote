import 'package:flutter/foundation.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

/// The phone's IANA time zone (e.g. Asia/Jerusalem), for rules that run on
/// a server in another zone.
Future<String> localTimeZone() async {
  try {
    return (await FlutterTimezone.getLocalTimezone()).identifier;
  } catch (e) {
    debugPrint('localTimeZone: $e');
    return 'Asia/Jerusalem';
  }
}
