import '../../../../core/backend/active_backend.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../device_import/presentation/pages/import_devices_page.dart';
import '../../../devices/presentation/widgets/device_picker_sheet.dart';
import '../bloc/dashboard_bloc.dart';

enum _AddChoice { direct, hub, import }

/// Pins a card to [roomId]: a direct device shortcut, or an IR remote hub —
/// or opens the import of devices set up in other apps.
Future<void> showAddCardSheet(BuildContext context, String roomId) async {
  final choice = await showAppSheet<_AddChoice>(
    context,
    title: t.dashboard.addCard,
    builder: (context) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        0,
        AppSpacing.marginMobile,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Option(
            icon: Icons.touch_app_rounded,
            title: t.dashboard.directCard,
            subtitle: t.dashboard.directCardHint,
            onTap: () => Navigator.pop(context, _AddChoice.direct),
          ),
          const SizedBox(height: AppSpacing.sm),
          _Option(
            icon: Icons.settings_remote_rounded,
            title: t.dashboard.hubCard,
            subtitle: t.dashboard.hubCardHint,
            onTap: () => Navigator.pop(context, _AddChoice.hub),
          ),
          if (!ActiveBackend.isTuya) ...[
            const SizedBox(height: AppSpacing.sm),
            _Option(
              icon: Icons.download_rounded,
              title: t.deviceImport.button,
              subtitle:
                  '${t.deviceImport.sources.tuya} · ${t.deviceImport.sources.googleHome} · Apple Home',
              onTap: () => Navigator.pop(context, _AddChoice.import),
            ),
          ],
        ],
      ),
    ),
  );
  if (choice == null || !context.mounted) return;
  if (choice == _AddChoice.import) {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ImportDevicesPage()),
    );
    return;
  }
  final isHub = choice == _AddChoice.hub;
  final picked = await showDevicePicker(
    context,
    title: isHub ? t.dashboard.pickHub : t.dashboard.pickDevice,
    filter: (e) => isHub ? e.domain == 'remote' : e.domain != 'remote',
  );
  if (picked == null || picked.isEmpty || !context.mounted) return;
  context.read<DashboardBloc>().add(
    DashboardEvent.addCard(
      roomId: roomId,
      entityId: picked.single,
      isHub: isHub,
    ),
  );
}

class _Option extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _Option({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary.withValues(alpha: 0.1),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.title.copyWith(fontSize: 16)),
                const SizedBox(height: 2),
                Text(subtitle, style: AppTextStyles.bodySecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
