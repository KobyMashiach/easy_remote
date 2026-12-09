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
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/glass_nav_dock.dart';
import '../../domain/entities/smart_scene.dart';
import '../../../timer_programs/presentation/widgets/programs_section.dart';
import '../bloc/scenes_bloc.dart';
import '../widgets/scene_text.dart';

class ScenesPage extends StatelessWidget {
  const ScenesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ScenesBloc, ScenesState>(
      listener: (context, state) {
        switch (state) {
          case Ran():
            showAppSnack(context, t.scenes.ran);
          case ErrorMessage(:final error):
            showAppSnack(context, t.common.error(message: error));
          default:
        }
      },
      builder: (context, state) {
        return Scaffold(
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          floatingActionButton: Padding(
            padding: EdgeInsets.only(
              bottom: GlassNavDock.fabBottom(context) - AppSpacing.gutter,
            ),
            child: FloatingActionButton.extended(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              onPressed: () => context.pushNamed(Routing.sceneEditor),
              icon: const Icon(Icons.add_rounded),
              label: Text(t.scenes.create),
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              final bloc = context.read<ScenesBloc>()
                ..add(const ScenesEvent.init());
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
                        AppSpacing.gutter,
                      ),
                      child: Text(
                        t.scenes.title,
                        style: AppTextStyles.headline,
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: ProgramsSection()),
                if (state is Loading && state.scenes.isEmpty)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.scenes.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: EmptyState(
                        icon: Icons.auto_awesome_rounded,
                        title: t.scenes.empty,
                        subtitle: t.scenes.emptyHint,
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.marginMobile,
                      0,
                      AppSpacing.marginMobile,
                      GlassNavDock.bottomPadding(context, withFab: true),
                    ),
                    sliver: SliverList.separated(
                      itemCount: state.scenes.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, i) =>
                          _SceneCard(scene: state.scenes[i]),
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

class _SceneCard extends StatelessWidget {
  final SmartScene scene;

  const _SceneCard({required this.scene});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ScenesBloc>();
    return AppCard(
      // Scenes made in Smart Life that do things this app can't show are
      // run and switched here, and edited there.
      onTap: scene.editable
          ? () => context.pushNamed(Routing.sceneEditor, extra: scene)
          : null,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: scene.enabled ? 0.12 : 0.05,
              ),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(
              scene.isManual ? Icons.touch_app_rounded : Icons.schedule_rounded,
              color: scene.enabled ? AppColors.primary : AppColors.inkTertiary,
            ),
          ),
          const SizedBox(width: AppSpacing.gutter),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scene.name,
                  style: AppTextStyles.title.copyWith(fontSize: 16),
                ),
                const SizedBox(height: 2),
                Text(
                  scene.editable
                      ? '${sceneTriggerText(scene)} · ${t.scenes.actionsCount(n: scene.actions.length)}'
                      : t.scenes.fromSmartLife,
                  style: AppTextStyles.labelSm,
                ),
              ],
            ),
          ),
          if (!scene.isManual || !scene.runnable)
            Switch(
              value: scene.enabled,
              onChanged: (v) => bloc.add(ScenesEvent.setEnabled(scene, v)),
            ),
          if (scene.runnable)
            IconButton.filledTonal(
              tooltip: t.scenes.run,
              onPressed: () => bloc.add(ScenesEvent.run(scene)),
              icon: const Icon(Icons.play_arrow_rounded),
            ),
        ],
      ),
    );
  }
}
