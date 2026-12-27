import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../../core/widgets/glass_nav_dock.dart';
import '../../../devices/domain/entities/device_kind.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc, DevicesStateX;
import '../../../devices/presentation/widgets/device_picker_sheet.dart';
import '../../data/models/widget_config_model.dart';
import '../bloc/home_widgets_bloc.dart';
import '../widgets/shortcuts_section.dart';

/// Chooses what the three native home-screen widgets show.
class HomeWidgetsPage extends StatelessWidget {
  const HomeWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeWidgetsBloc, HomeWidgetsState>(
      listener: (context, state) {
        switch (state) {
          case Saved():
            showAppSnack(context, t.widgets.synced);
          case ErrorMessage(:final error):
            showAppSnack(context, t.common.error(message: error));
          default:
        }
      },
      builder: (context, state) {
        final config = state.config;
        void save(WidgetConfigModel next) =>
            context.read<HomeWidgetsBloc>().add(HomeWidgetsEvent.save(next));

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
                Text(t.widgets.title, style: AppTextStyles.headline),
                const SizedBox(height: AppSpacing.xs),
                Text(t.widgets.subtitle, style: AppTextStyles.bodySecondary),
                const SizedBox(height: AppSpacing.md),
                _WidgetCard(
                  icon: Icons.view_list_rounded,
                  title: t.widgets.list,
                  subtitle: t.widgets.listHint,
                  entityIds: config.listEntityIds,
                  max: WidgetConfigModel.listMax,
                  onPick: () async {
                    final picked = await showDevicePicker(
                      context,
                      title: t.widgets.pick,
                      max: WidgetConfigModel.listMax,
                      initial: config.listEntityIds,
                      filter: (e) => e.isToggleable,
                    );
                    if (picked != null) {
                      save(config.copyWith(listEntityIds: picked));
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                _WidgetCard(
                  icon: Icons.grid_view_rounded,
                  title: t.widgets.grid,
                  subtitle: t.widgets.gridHint,
                  entityIds: config.gridEntityIds,
                  max: WidgetConfigModel.gridMax,
                  onPick: () async {
                    final picked = await showDevicePicker(
                      context,
                      title: t.widgets.pick,
                      max: WidgetConfigModel.gridMax,
                      initial: config.gridEntityIds,
                      filter: (e) => e.isToggleable,
                    );
                    if (picked != null) {
                      save(config.copyWith(gridEntityIds: picked));
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                _WidgetCard(
                  icon: Icons.donut_large_rounded,
                  title: t.widgets.single,
                  subtitle: t.widgets.singleHint,
                  entityIds: [?config.singleEntityId],
                  max: 1,
                  onPick: () async {
                    final devices = context.read<DevicesBloc>().state;
                    final picked = await showDevicePicker(
                      context,
                      title: t.widgets.pickOne,
                      filter: (e) =>
                          e.isToggleable &&
                          (devices.kindOf(e.entityId) == DeviceKind.boiler ||
                              e.domain == 'switch' ||
                              e.domain == 'water_heater'),
                    );
                    if (picked != null && picked.isNotEmpty) {
                      save(config.copyWith(singleEntityId: picked.single));
                    }
                  },
                ),
                const ShortcutsSection(),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: AppColors.inkSecondary,
                    ),
                    const SizedBox(width: AppSpacing.base),
                    Expanded(
                      child: Text(
                        t.widgets.howTo,
                        style: AppTextStyles.labelSm,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _WidgetCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> entityIds;
  final int max;
  final VoidCallback onPick;

  const _WidgetCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.entityIds,
    required this.max,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final devices = context.watch<DevicesBloc>().state;
    return AppCard(
      onTap: onPick,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(icon, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.title.copyWith(fontSize: 16),
                    ),
                    Text(subtitle, style: AppTextStyles.labelSm),
                  ],
                ),
              ),
              if (max > 1)
                Text(
                  t.widgets.selected(n: entityIds.length, max: max),
                  style: AppTextStyles.labelSm,
                ),
            ],
          ),
          if (entityIds.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs + 2,
              runSpacing: AppSpacing.xs + 2,
              children: [
                for (final id in entityIds)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    side: const BorderSide(color: AppColors.outline),
                    backgroundColor: AppColors.background,
                    avatar: Icon(
                      DeviceVisuals.icon(devices.kindOf(id)),
                      size: 16,
                    ),
                    label: Text(
                      devices.entity(id)?.friendlyName ?? id,
                      style: AppTextStyles.labelSm,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
