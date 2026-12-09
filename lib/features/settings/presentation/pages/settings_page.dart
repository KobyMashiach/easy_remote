import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/tuya/tuya_region.dart';
import '../../../../core/network/connection_status.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/connection_pill.dart';
import '../../../../core/widgets/glass_nav_dock.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../connection/presentation/bloc/server_connection_bloc.dart';
import '../../../energy/domain/repositories/energy_repository.dart';
import '../../../energy/presentation/energy_format.dart';
import '../../../energy/presentation/widgets/price_sheet.dart';
import '../../../connection/presentation/pages/connection_page.dart';
import '../../../connection/presentation/pages/tuya_setup_page.dart';
import '../../../device_import/presentation/pages/import_devices_page.dart';
import '../../../timers/presentation/pages/timers_page.dart';
import '../../../home_share/presentation/pages/home_share_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.watch<ServerConnectionBloc>().state.config;
    final tuya = config?.isTuya ?? false;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.gutter,
            AppSpacing.marginMobile,
            GlassNavDock.bottomPadding(context),
          ),
          children: [
            Text(t.settings.title, style: AppTextStyles.headline),
            SectionLabel(t.settings.server, trailing: const ConnectionPill()),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  if (tuya) ...[
                    _Row(
                      icon: Icons.cloud_rounded,
                      title: t.backend.account,
                      value: t.backend.smartLife,
                    ),
                    const Divider(indent: 56),
                    _Row(
                      icon: Icons.public_rounded,
                      title: t.connection.tuya.dataCenter,
                      value: TuyaSetupPage.regionLabel(
                        TuyaRegion.fromBaseUrl(config!.localUrl),
                      ),
                    ),
                  ] else ...[
                    _Row(
                      icon: Icons.wifi_rounded,
                      title: t.connection.localUrl,
                      value: config?.localUrl ?? '—',
                    ),
                    const Divider(indent: 56),
                    _Row(
                      icon: Icons.public_rounded,
                      title: t.connection.remoteUrl,
                      value: config?.remoteUrl ?? '—',
                    ),
                  ],
                  const Divider(indent: 56),
                  ValueListenableBuilder<HaConnectionStatus>(
                    valueListenable: ConnectionStatusService().status,
                    builder: (context, status, _) => _Row(
                      icon: Icons.sync_rounded,
                      title: t.settings.status,
                      value: status.activeBaseUrl ?? '—',
                      trailing: IconButton(
                        tooltip: t.common.retry,
                        icon: const Icon(Icons.refresh_rounded),
                        onPressed: () => tuya
                            ? Injector().tuya.refreshNow()
                            : Injector().webSocket.reconnectNow(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (tuya && Injector().tuya.irProblem != null) ...[
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                color: AppColors.warning.withValues(alpha: 0.1),
                shadows: const [],
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      color: AppColors.warning,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        t.backend.irMissing,
                        style: AppTextStyles.body,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ConnectionPage(editing: true),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.edit_rounded, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      t.settings.editServer,
                      style: AppTextStyles.label,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.inkTertiary,
                  ),
                ],
              ),
            ),
            if (!tuya) const SizedBox(height: AppSpacing.sm),
            if (!tuya)
              AppCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ImportDevicesPage(),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.download_rounded,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        t.deviceImport.title,
                        style: AppTextStyles.label,
                      ),
                    ),
                    const Icon(
                      Icons.chevron_left_rounded,
                      color: AppColors.inkTertiary,
                    ),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const TimersPage()),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer_outlined, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(t.timers.pageTitle, style: AppTextStyles.label),
                  ),
                  const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.inkTertiary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const HomeSharePage()),
              ),
              child: Row(
                children: [
                  const Icon(Icons.group_add_rounded, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(t.share.title, style: AppTextStyles.label),
                  ),
                  const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.inkTertiary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              onTap: () {
                context.read<ServerConnectionBloc>().add(
                  const ServerConnectionEvent.disconnect(),
                );
                context.go(Routing.connect);
              },
              child: Row(
                children: [
                  const Icon(Icons.logout_rounded, color: AppColors.danger),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    t.settings.disconnect,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.danger,
                    ),
                  ),
                ],
              ),
            ),
            SectionLabel(t.energy.settingsSection),
            const _EnergySettings(),
            SectionLabel(t.settings.about),
            AppCard(
              child: Text(
                t.settings.aboutText,
                style: AppTextStyles.bodySecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Widget? trailing;

  const _Row({
    required this.icon,
    required this.title,
    required this.value,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.inkSecondary),
      title: Text(title, style: AppTextStyles.labelSm),
      subtitle: Text(
        value,
        style: AppTextStyles.body,
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.start,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: trailing,
    );
  }
}

/// The usage screen, and the price every cost on it is computed with.
class _EnergySettings extends StatefulWidget {
  const _EnergySettings();

  @override
  State<_EnergySettings> createState() => _EnergySettingsState();
}

class _EnergySettingsState extends State<_EnergySettings> {
  @override
  Widget build(BuildContext context) {
    final repository = context.read<EnergyRepository>();
    final price = repository.agorotPerKwh;
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(
              Icons.insights_rounded,
              color: AppColors.inkSecondary,
            ),
            title: Text(t.energy.title, style: AppTextStyles.label),
            trailing: const Icon(
              Icons.chevron_left_rounded,
              color: AppColors.inkTertiary,
            ),
            onTap: () => context.pushNamed(Routing.energy),
          ),
          const Divider(indent: 56),
          ListTile(
            leading: const Icon(
              Icons.payments_rounded,
              color: AppColors.inkSecondary,
            ),
            title: Text(t.energy.price, style: AppTextStyles.labelSm),
            subtitle: Text(
              t.energy.priceValue(value: formatKwh(price)),
              style: AppTextStyles.body,
            ),
            onTap: () async {
              final value = await showPriceSheet(context, price);
              if (value == null) return;
              await repository.setAgorotPerKwh(value);
              if (mounted) setState(() {});
            },
          ),
        ],
      ),
    );
  }
}
