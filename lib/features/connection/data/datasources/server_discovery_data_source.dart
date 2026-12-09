import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:nsd/nsd.dart' as nsd;

import '../../domain/entities/discovered_server.dart';

abstract class ServerDiscoveryDataSource {
  Future<List<DiscoveredServer>> discover({Duration timeout});
}

/// Finds Home Assistant on the LAN: it announces itself over mDNS as
/// `_home-assistant._tcp`, with its URLs in the TXT record. If nothing
/// answers (some routers drop multicast), the default address
/// `homeassistant.local:8123` is probed directly.
class ServerDiscoveryDataSourceImpl implements ServerDiscoveryDataSource {
  final Dio _dio;

  ServerDiscoveryDataSourceImpl({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 3),
              receiveTimeout: const Duration(seconds: 3),
            ),
          );

  static const _serviceType = '_home-assistant._tcp';
  static const _fallback = 'http://homeassistant.local:8123';

  @override
  Future<List<DiscoveredServer>> discover({
    Duration timeout = const Duration(seconds: 4),
  }) async {
    final found = <String, DiscoveredServer>{};
    nsd.Discovery? discovery;
    try {
      discovery = await nsd.startDiscovery(
        _serviceType,
        ipLookupType: nsd.IpLookupType.v4,
      );
      await Future<void>.delayed(timeout);
      for (final service in discovery.services) {
        final server = _fromService(service);
        if (server != null) found[server.baseUrl] = server;
      }
    } catch (e) {
      debugPrint('ServerDiscovery: mDNS failed: $e');
    } finally {
      if (discovery != null) {
        try {
          await nsd.stopDiscovery(discovery);
        } catch (_) {}
      }
    }
    if (found.isEmpty && await isHomeAssistant(_fallback)) {
      found[_fallback] = const DiscoveredServer(
        name: 'Home Assistant',
        baseUrl: _fallback,
      );
    }
    return found.values.toList();
  }

  DiscoveredServer? _fromService(nsd.Service service) {
    String? txt(String key) {
      final raw = service.txt?[key];
      return raw == null ? null : utf8.decode(raw, allowMalformed: true).trim();
    }

    final port = service.port ?? 8123;
    final ip = service.addresses?.firstOrNull?.address;
    final host = service.host?.replaceFirst(RegExp(r'\.$'), '');
    // The TXT URL is what HA itself is configured with; the IP is the most
    // dependable fallback (Android resolves `.local` names unreliably).
    final url = [
      txt('internal_url'),
      txt('base_url'),
      if (ip != null) 'http://$ip:$port',
      if (host != null) 'http://$host:$port',
    ].whereType<String>().where((u) => u.startsWith('http')).firstOrNull;
    if (url == null) return null;
    return DiscoveredServer(
      name: txt('location_name') ?? service.name ?? 'Home Assistant',
      baseUrl: url.replaceFirst(RegExp(r'/+$'), ''),
      version: txt('version'),
    );
  }

  /// `/auth/providers` answers without a token, and only on Home Assistant.
  Future<bool> isHomeAssistant(String baseUrl) async {
    try {
      final response = await _dio.get<dynamic>('$baseUrl/auth/providers');
      return response.statusCode == 200 && '${response.data}'.contains('type');
    } catch (_) {
      return false;
    }
  }
}
