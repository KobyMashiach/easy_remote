import '../../../../core/backend/active_backend.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../devices/domain/entities/device_kind.dart';
import '../../../devices/domain/repositories/devices_repository.dart';
import '../../../devices/domain/usecases/pair_device_usecase.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart';
import '../../../devices/presentation/widgets/device_picker_sheet.dart';
import '../../../devices/presentation/widgets/device_status_text.dart';
import '../bloc/dashboard_bloc.dart';

/// An IR blaster's screen: every device it drives, one tap from its
/// controls, and the ways to bring a new device in.
class HubPage extends StatelessWidget {
  final String cardId;

  const HubPage({super.key, required this.cardId});

  @override
  Widget build(BuildContext context) {
    final card = context.watch<DashboardBloc>().state.card(cardId);
    final devices = context.watch<DevicesBloc>().state;
    if (card == null) return const Scaffold();
    final hub = devices.entity(card.entityId);
    // Smart Life: the air conditioners learned on this hub belong to it.
    final hubDeviceId = hub?.attributes['tuya_device_id'];
    final children = <String>{
      ...card.childEntityIds,
      if (hubDeviceId != null)
        for (final e in devices.entities.values)
          if (e.attributes['tuya_ir_hub_id'] == hubDeviceId) e.entityId,
    }.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(card.title ?? hub?.friendlyName ?? card.entityId),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => _showAddDevice(context, card.childEntityIds),
        icon: const Icon(Icons.add_rounded),
        label: Text(t.hub.addDevice),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          0,
          AppSpacing.marginMobile,
          120,
        ),
        children: [
          AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                  child: const Icon(
                    Icons.settings_remote_rounded,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.gutter),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.device.kinds.irHub, style: AppTextStyles.labelSm),
                      Text(
                        card.entityId,
                        style: AppTextStyles.body,
                        textDirection: TextDirection.ltr,
                      ),
                    ],
                  ),
                ),
                Text(
                  deviceStatusText(hub, DeviceKind.irHub),
                  style: AppTextStyles.labelSm,
                ),
              ],
            ),
          ),
          SectionLabel(t.hub.children),
          if (children.isEmpty)
            EmptyState(icon: Icons.link_off_rounded, title: t.hub.noChildren)
          else
            for (final entityId in children)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _ChildTile(cardId: cardId, entityId: entityId),
              ),
        ],
      ),
    );
  }

  Future<void> _showAddDevice(BuildContext context, List<String> linked) async {
    final dashboard = context.read<DashboardBloc>();
    final pair = PairDeviceUseCase(context.read<DevicesRepository>());
    final choice = await showAppSheet<String>(
      context,
      title: t.hub.addDevice,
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
              icon: Icons.link_rounded,
              title: t.hub.linkExisting,
              subtitle: t.hub.linkExistingHint,
              onTap: () => Navigator.pop(context, 'link'),
            ),
            if (!ActiveBackend.isTuya) ...[
              const SizedBox(height: AppSpacing.sm),
              _Option(
                icon: Icons.hub_rounded,
                title: t.hub.zigbeePair,
                subtitle: t.hub.zigbeePairHint,
                onTap: () => Navigator.pop(context, 'zigbee'),
              ),
              const SizedBox(height: AppSpacing.sm),
              _Option(
                icon: Icons.qr_code_2_rounded,
                title: t.hub.matterPair,
                subtitle: t.hub.matterPairHint,
                onTap: () => Navigator.pop(context, 'matter'),
              ),
            ],
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    try {
      switch (choice) {
        case 'link':
          final picked = await showDevicePicker(
            context,
            title: t.hub.linkExisting,
            filter: (e) => e.domain != 'remote' && !linked.contains(e.entityId),
          );
          if (picked != null && picked.isNotEmpty) {
            dashboard.add(DashboardEvent.linkHubChild(cardId, picked.single));
          }
        case 'zigbee':
          await pair.zigbee();
          if (context.mounted) showAppSnack(context, t.hub.zigbeeStarted);
        case 'matter':
          final code = await _askMatterCode(context);
          if (code == null || code.isEmpty) return;
          await pair.matter(code);
          if (context.mounted) showAppSnack(context, t.hub.matterStarted);
      }
    } catch (e) {
      if (context.mounted) showAppSnack(context, t.common.error(message: '$e'));
    }
  }

  Future<String?> _askMatterCode(BuildContext context) {
    final controller = TextEditingController();
    return showAppSheet<String>(
      context,
      title: t.hub.matterPair,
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
            TextField(
              controller: controller,
              autofocus: true,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(hintText: t.hub.matterCode),
            ),
            const SizedBox(height: AppSpacing.gutter),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: Text(t.common.next),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChildTile extends StatelessWidget {
  final String cardId;
  final String entityId;

  const _ChildTile({required this.cardId, required this.entityId});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DevicesBloc>().state;
    final entity = state.entity(entityId);
    final kind = state.kindOf(entityId);
    final accent = DeviceVisuals.accent(kind, state: entity?.state);
    final active = entity?.isActive ?? false;
    return AppCard(
      onTap: () => context.pushNamed(
        Routing.device,
        queryParameters: {'entity': entityId},
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutter,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: active ? accent : accent.withValues(alpha: 0.12),
            child: Icon(
              DeviceVisuals.icon(kind, active: active),
              color: active ? Colors.white : accent,
            ),
          ),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entity?.friendlyName ?? entityId,
                  style: AppTextStyles.label,
                ),
                Text(
                  deviceStatusText(entity, kind),
                  style: AppTextStyles.labelSm,
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (_) => context.read<DashboardBloc>().add(
              DashboardEvent.unlinkHubChild(cardId, entityId),
            ),
            itemBuilder: (context) => [
              PopupMenuItem(value: 'unlink', child: Text(t.hub.unlink)),
            ],
          ),
        ],
      ),
    );
  }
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
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.label),
                Text(subtitle, style: AppTextStyles.labelSm),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
