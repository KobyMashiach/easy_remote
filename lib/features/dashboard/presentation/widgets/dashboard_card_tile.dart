import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_motion.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../devices/domain/entities/device_kind.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart';
import '../../../devices/presentation/widgets/device_status_text.dart';
import '../../data/models/dashboard_card_model.dart';
import '../bloc/dashboard_bloc.dart';

/// A dashboard card. A direct card opens its device; its icon is a power
/// button. A hub card opens the IR remote's device list.
class DashboardCardTile extends StatelessWidget {
  final DashboardCardModel card;
  final bool editing;

  const DashboardCardTile({
    super.key,
    required this.card,
    required this.editing,
  });

  void _open(BuildContext context) {
    if (card.isHub) {
      context.pushNamed(Routing.hub, pathParameters: {'cardId': card.id});
    } else {
      context.pushNamed(
        Routing.device,
        queryParameters: {'entity': card.entityId},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DevicesBloc>().state;
    final entity = state.entity(card.entityId);
    final kind = card.isHub ? DeviceKind.irHub : state.kindOf(card.entityId);
    final active = !card.isHub && (entity?.isActive ?? false);
    final accent = DeviceVisuals.accent(kind, state: entity?.state);
    final name = card.title ?? entity?.friendlyName ?? card.entityId;
    final status = card.isHub
        ? t.dashboard.devicesCount(n: card.childEntityIds.length)
        : deviceStatusText(entity, kind);
    final toggleable =
        !card.isHub &&
        (entity?.isToggleable ?? false) &&
        (entity?.isAvailable ?? false);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: AppCard(
            onTap: editing ? null : () => _open(context),
            color: active ? accent.withValues(alpha: 0.10) : AppColors.surface,
            padding: const EdgeInsets.all(AppSpacing.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      button: toggleable,
                      toggled: toggleable ? active : null,
                      label: name,
                      child: GestureDetector(
                        onTap: toggleable && !editing
                            ? () {
                                HapticFeedback.lightImpact();
                                context.read<DevicesBloc>().add(
                                  DevicesEvent.toggle(card.entityId),
                                );
                              }
                            : null,
                        child: AnimatedContainer(
                          duration: AppMotion.fade(context, AppMotion.standard),
                          curve: AppMotion.easeOut,
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: active
                                ? accent
                                : accent.withValues(alpha: 0.12),
                          ),
                          child: Icon(
                            DeviceVisuals.icon(kind, active: active),
                            color: active ? Colors.white : accent,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (card.isHub)
                      const Icon(
                        Icons.chevron_left_rounded,
                        color: AppColors.inkTertiary,
                      ),
                  ],
                ),
                const Spacer(),
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.label.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 2),
                AnimatedSwitcher(
                  duration: AppMotion.fade(context, AppMotion.quick),
                  child: Text(
                    status,
                    key: ValueKey(status),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.labelSm.copyWith(
                      color: active ? accent : AppColors.inkSecondary,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (editing)
          PositionedDirectional(
            top: -6,
            start: -6,
            child: Semantics(
              button: true,
              label: t.dashboard.removeCard,
              child: GestureDetector(
                onTap: () => context.read<DashboardBloc>().add(
                  DashboardEvent.removeCard(card.id),
                ),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: AppColors.ink,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
