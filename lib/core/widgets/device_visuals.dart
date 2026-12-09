import 'package:flutter/material.dart';

import '../../features/devices/domain/entities/device_kind.dart';
import '../constants/app_colors.dart';

/// The icon and accent colour a device wears everywhere in the app.
abstract class DeviceVisuals {
  static IconData icon(DeviceKind kind, {bool active = false}) =>
      switch (kind) {
        DeviceKind.boiler => Icons.water_drop_rounded,
        DeviceKind.climate => Icons.ac_unit_rounded,
        DeviceKind.light =>
          active ? Icons.lightbulb_rounded : Icons.lightbulb_outline_rounded,
        DeviceKind.cover => Icons.blinds_rounded,
        DeviceKind.fan => Icons.mode_fan_off_rounded,
        DeviceKind.plug => Icons.power_rounded,
        DeviceKind.switcher => Icons.toggle_on_rounded,
        DeviceKind.irHub => Icons.settings_remote_rounded,
        DeviceKind.sensor => Icons.sensors_rounded,
        DeviceKind.generic => Icons.devices_other_rounded,
      };

  static Color accent(DeviceKind kind, {String? state}) => switch (kind) {
    DeviceKind.boiler => AppColors.heat,
    DeviceKind.climate => switch (state) {
      'heat' => AppColors.heat,
      'dry' => AppColors.dry,
      'fan_only' => AppColors.fan,
      _ => AppColors.cool,
    },
    DeviceKind.light => AppColors.warning,
    DeviceKind.fan => AppColors.fan,
    _ => AppColors.primary,
  };

  static IconData hvacIcon(String mode) => switch (mode) {
    'heat' => Icons.local_fire_department_rounded,
    'cool' => Icons.ac_unit_rounded,
    'dry' => Icons.water_drop_outlined,
    'fan_only' => Icons.air_rounded,
    'auto' || 'heat_cool' => Icons.autorenew_rounded,
    _ => Icons.power_settings_new_rounded,
  };

  static Color hvacColor(String mode) => switch (mode) {
    'heat' => AppColors.heat,
    'cool' => AppColors.cool,
    'dry' => AppColors.dry,
    'fan_only' => AppColors.fan,
    _ => AppColors.primary,
  };
}
