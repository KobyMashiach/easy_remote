import 'package:flutter/material.dart';

import '../../../../core/utils/i18n/strings.g.dart';
import '../../domain/entities/import_source.dart';

String importSourceTitle(ImportSource s) => switch (s) {
  ImportSource.tuya => t.deviceImport.sources.tuya,
  ImportSource.googleHome => t.deviceImport.sources.googleHome,
  ImportSource.appleHomeMatter => t.deviceImport.sources.appleHomeMatter,
  ImportSource.appleHomeKit => t.deviceImport.sources.appleHomeKit,
};

String importSourceHint(ImportSource s) => switch (s) {
  ImportSource.tuya => t.deviceImport.sources.tuyaHint,
  ImportSource.googleHome => t.deviceImport.sources.googleHomeHint,
  ImportSource.appleHomeMatter => t.deviceImport.sources.appleHomeMatterHint,
  ImportSource.appleHomeKit => t.deviceImport.sources.appleHomeKitHint,
};

List<String> importSourceSteps(ImportSource s) => switch (s) {
  ImportSource.tuya => t.deviceImport.steps.tuya,
  ImportSource.googleHome => t.deviceImport.steps.googleHome,
  ImportSource.appleHomeMatter => t.deviceImport.steps.appleHomeMatter,
  ImportSource.appleHomeKit => t.deviceImport.steps.appleHomeKit,
};

IconData importSourceIcon(ImportSource s) => switch (s) {
  ImportSource.tuya => Icons.cloud_sync_rounded,
  ImportSource.googleHome => Icons.home_work_rounded,
  ImportSource.appleHomeMatter => Icons.hub_rounded,
  ImportSource.appleHomeKit => Icons.home_rounded,
};

String flowFieldLabel(String name) => switch (name) {
  'user_code' => t.deviceImport.fields.user_code,
  'pairing_code' => t.deviceImport.fields.pairing_code,
  'device' => t.deviceImport.fields.device,
  _ => name.replaceAll('_', ' '),
};

String flowErrorText(String code) => switch (code) {
  'login_error' => t.deviceImport.errors.login_error,
  'invalid_auth' => t.deviceImport.errors.invalid_auth,
  'cannot_connect' => t.deviceImport.errors.cannot_connect,
  'authentication_error' => t.deviceImport.errors.authentication_error,
  _ => t.deviceImport.errors.generic(code: code),
};

String flowAbortText(String reason) => switch (reason) {
  'already_configured' => t.deviceImport.aborts.already_configured,
  'already_in_progress' => t.deviceImport.aborts.already_in_progress,
  'no_devices' || 'no_devices_found' => t.deviceImport.aborts.no_devices,
  _ => t.deviceImport.aborts.generic(reason: reason),
};
