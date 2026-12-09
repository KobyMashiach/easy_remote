import '../../../../core/backend/active_backend.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_motion.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/connection_pill.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/glass_nav_dock.dart';
import '../../../timers/presentation/pages/timers_page.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart';
import '../../data/models/dashboard_card_model.dart';
import '../../data/models/room_model.dart';
import '../bloc/dashboard_bloc.dart';
import '../../../device_import/presentation/pages/import_devices_page.dart';
import '../modal_bottom_sheet/add_card_sheet.dart';
import '../widgets/dashboard_card_tile.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final cards = state.cardsIn(state.selectedRoomId);
        return Scaffold(
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          floatingActionButton: Padding(
            padding: EdgeInsets.only(
              bottom: GlassNavDock.fabBottom(context) - AppSpacing.gutter,
            ),
            child: FloatingActionButton(
              tooltip: t.dashboard.addCard,
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: const CircleBorder(),
              onPressed: () => showAddCardSheet(context, state.selectedRoomId),
              child: const Icon(Icons.add_rounded),
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              final bloc = context.read<DevicesBloc>()
                ..add(const DevicesEvent.refresh());
              await bloc.stream.firstWhere((s) => s is! Loading);
            },
            child: CustomScrollView(
              slivers: [
                SliverSafeArea(
                  bottom: false,
                  sliver: SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.marginMobile,
                        AppSpacing.gutter,
                        AppSpacing.marginMobile,
                        0,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.dashboard.title,
                                  style: AppTextStyles.headline,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                const ConnectionPill(),
                              ],
                            ),
                          ),
                          if (!ActiveBackend.isTuya) ...[
                            IconButton.filledTonal(
                              tooltip: t.deviceImport.button,
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const ImportDevicesPage(),
                                ),
                              ),
                              icon: const Icon(Icons.download_rounded),
                            ),
                            const SizedBox(width: AppSpacing.base),
                          ],
                          IconButton.filledTonal(
                            tooltip: t.timers.pageTitle,
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const TimersPage(),
                              ),
                            ),
                            icon: const Icon(Icons.timer_outlined),
                          ),
                          const SizedBox(width: AppSpacing.base),
                          IconButton.filledTonal(
                            tooltip: state.editing
                                ? t.common.done
                                : t.common.edit,
                            onPressed: () => context.read<DashboardBloc>().add(
                              DashboardEvent.setEditing(!state.editing),
                            ),
                            icon: Icon(
                              state.editing
                                  ? Icons.check_rounded
                                  : Icons.edit_rounded,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: _RoomTabs(state: state)),
                if (state.editing && cards.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.marginMobile,
                        0,
                        AppSpacing.marginMobile,
                        AppSpacing.sm,
                      ),
                      child: Text(
                        t.dashboard.editHint,
                        style: AppTextStyles.labelSm,
                      ),
                    ),
                  ),
                if (cards.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: EmptyState(
                        icon: Icons.dashboard_customize_rounded,
                        title: t.dashboard.empty,
                        subtitle: t.dashboard.emptyHint,
                        action: Column(
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(220, 48),
                              ),
                              onPressed: () => showAddCardSheet(
                                context,
                                state.selectedRoomId,
                              ),
                              icon: const Icon(Icons.add_rounded),
                              label: Text(t.dashboard.addCard),
                            ),
                            if (!ActiveBackend.isTuya) ...[
                              const SizedBox(height: AppSpacing.sm),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(220, 48),
                                ),
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const ImportDevicesPage(),
                                  ),
                                ),
                                icon: const Icon(Icons.download_rounded),
                                label: Text(t.deviceImport.button),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.marginMobile,
                      AppSpacing.xs,
                      AppSpacing.marginMobile,
                      GlassNavDock.bottomPadding(context, withFab: true),
                    ),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: AppSpacing.sm,
                            crossAxisSpacing: AppSpacing.sm,
                            childAspectRatio: 1.1,
                          ),
                      itemCount: cards.length,
                      itemBuilder: (context, i) => _ReorderableCard(
                        key: ValueKey(cards[i].id),
                        card: cards[i],
                        index: i,
                        editing: state.editing,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// A card that can be long-pressed and dropped onto another card's slot.
class _ReorderableCard extends StatelessWidget {
  final DashboardCardModel card;
  final int index;
  final bool editing;

  const _ReorderableCard({
    super.key,
    required this.card,
    required this.index,
    required this.editing,
  });

  @override
  Widget build(BuildContext context) {
    final tile = DashboardCardTile(card: card, editing: editing);
    return LayoutBuilder(
      builder: (context, constraints) => DragTarget<String>(
        onWillAcceptWithDetails: (details) => details.data != card.id,
        onAcceptWithDetails: (details) {
          HapticFeedback.mediumImpact();
          context.read<DashboardBloc>().add(
            DashboardEvent.moveCard(details.data, index),
          );
        },
        builder: (context, candidates, _) => AnimatedScale(
          scale: candidates.isNotEmpty ? 0.94 : 1,
          duration: AppMotion.move(context, AppMotion.quick),
          curve: AppMotion.easeOut,
          child: LongPressDraggable<String>(
            data: card.id,
            onDragStarted: HapticFeedback.mediumImpact,
            feedback: SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: Transform.scale(
                scale: 1.05,
                child: Material(type: MaterialType.transparency, child: tile),
              ),
            ),
            childWhenDragging: Opacity(opacity: 0.3, child: tile),
            child: tile,
          ),
        ),
      ),
    );
  }
}

class _RoomTabs extends StatelessWidget {
  final DashboardState state;

  const _RoomTabs({required this.state});

  String _name(RoomModel room) =>
      room.id == RoomModel.favoritesId ? t.dashboard.favorites : room.name;

  Future<String?> _askName(BuildContext context, {String initial = ''}) {
    final controller = TextEditingController(text: initial);
    return showAppSheet<String>(
      context,
      title: initial.isEmpty ? t.dashboard.addRoom : t.dashboard.renameRoom,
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
              decoration: InputDecoration(hintText: t.dashboard.roomName),
              onSubmitted: (v) => Navigator.pop(context, v),
            ),
            const SizedBox(height: AppSpacing.gutter),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: Text(t.common.save),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _roomMenu(BuildContext context, RoomModel room) async {
    if (room.id == RoomModel.favoritesId) return;
    final bloc = context.read<DashboardBloc>();
    final action = await showAppSheet<String>(
      context,
      title: room.name,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit_rounded),
            title: Text(t.dashboard.renameRoom),
            onTap: () => Navigator.pop(context, 'rename'),
          ),
          ListTile(
            leading: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.danger,
            ),
            title: Text(
              t.dashboard.deleteRoom,
              style: const TextStyle(color: AppColors.danger),
            ),
            onTap: () => Navigator.pop(context, 'delete'),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ),
    );
    if (!context.mounted) return;
    if (action == 'delete') bloc.add(DashboardEvent.deleteRoom(room.id));
    if (action == 'rename') {
      final name = await _askName(context, initial: room.name);
      if (name != null && name.trim().isNotEmpty) {
        bloc.add(DashboardEvent.renameRoom(room.id, name));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.marginMobile,
          vertical: AppSpacing.sm,
        ),
        children: [
          for (final room in state.rooms)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.base),
              child: _RoomChip(
                label: _name(room),
                selected: room.id == state.selectedRoomId,
                onTap: () => context.read<DashboardBloc>().add(
                  DashboardEvent.selectRoom(room.id),
                ),
                onLongPress: () => _roomMenu(context, room),
              ),
            ),
          _RoomChip(
            label: t.dashboard.addRoom,
            icon: Icons.add_rounded,
            selected: false,
            onTap: () async {
              final bloc = context.read<DashboardBloc>();
              final name = await _askName(context);
              if (name != null && name.trim().isNotEmpty) {
                bloc.add(DashboardEvent.addRoom(name));
              }
            },
          ),
        ],
      ),
    );
  }
}

class _RoomChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _RoomChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        onLongPress: onLongPress,
        child: AnimatedContainer(
          duration: AppMotion.fade(context, AppMotion.quick),
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.ink : AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.full),
            border: Border.all(
              color: selected ? AppColors.ink : AppColors.outline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: AppColors.inkSecondary),
                const SizedBox(width: AppSpacing.xs),
              ],
              Text(
                label,
                style: AppTextStyles.label.copyWith(
                  color: selected ? Colors.white : AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
