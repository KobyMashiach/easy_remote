import 'package:flutter/material.dart';

import '../backend/active_backend.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../network/connection_status.dart';
import '../utils/i18n/strings.g.dart';

/// Where the app is talking to the house from: the LAN, the remote URL, or
/// nowhere yet.
class ConnectionPill extends StatelessWidget {
  final VoidCallback? onTap;

  const ConnectionPill({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<HaConnectionStatus>(
      valueListenable: ConnectionStatusService().status,
      builder: (context, status, _) {
        final (color, label, icon) = switch (status.state) {
          HaConnectionState.connected when ActiveBackend.isTuya => (
            AppColors.primary,
            t.connection.connectedCloud,
            Icons.cloud_done_rounded,
          ),
          HaConnectionState.connected when status.isRemote => (
            AppColors.primary,
            t.connection.connectedRemote,
            Icons.public_rounded,
          ),
          HaConnectionState.connected => (
            AppColors.success,
            t.connection.connectedLocal,
            Icons.wifi_rounded,
          ),
          HaConnectionState.connecting => (
            AppColors.warning,
            t.connection.connecting,
            Icons.sync_rounded,
          ),
          HaConnectionState.authFailed => (
            AppColors.danger,
            t.connection.authFailed,
            Icons.key_off_rounded,
          ),
          HaConnectionState.disconnected => (
            AppColors.inkTertiary,
            t.connection.offline,
            Icons.cloud_off_rounded,
          ),
        };
        return Semantics(
          button: onTap != null,
          label: label,
          child: GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs + 2,
              ),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 14, color: color),
                  const SizedBox(width: AppSpacing.xs + 2),
                  Text(
                    label,
                    style: AppTextStyles.labelSm.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
