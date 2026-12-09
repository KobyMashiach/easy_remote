import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

import '../../../../core/network/ha_credentials.dart';
import '../../../../core/tuya/tuya_api.dart';

part 'server_config_model.freezed.dart';
part 'server_config_model.g.dart';

@freezed
@HiveType(typeId: 1)
sealed class ServerConfigModel with _$ServerConfigModel {
  static const hiveKey = 'serverConfigBox';
  static const singletonKey = 'server';

  const ServerConfigModel._();

  const factory ServerConfigModel({
    @HiveField(0) @JsonKey(name: 'local_url') required String localUrl,
    @HiveField(1) @JsonKey(name: 'remote_url') String? remoteUrl,
    @HiveField(2) @JsonKey(name: 'token') required String token,

    /// Set for Smart Life through Tuya's cloud instead of Home Assistant;
    /// then [localUrl] is the Tuya data center and [token] the Access Secret.
    @HiveField(3) @JsonKey(name: 'tuya_access_id') String? tuyaAccessId,
  }) = _ServerConfigModel;

  factory ServerConfigModel.fromJson(Map<String, dynamic> json) =>
      _$ServerConfigModelFromJson(json);

  bool get isTuya => tuyaAccessId != null;

  TuyaCredentials toTuyaCredentials() => TuyaCredentials(
    baseUrl: localUrl,
    accessId: tuyaAccessId!.trim(),
    accessSecret: token.trim(),
  );

  HaCredentials toCredentials() => HaCredentials(
    baseUrls: [
      for (final url in [localUrl, remoteUrl])
        if (url != null && url.trim().isNotEmpty) HaCredentials.normalize(url),
    ],
    token: token.trim(),
  );
}
