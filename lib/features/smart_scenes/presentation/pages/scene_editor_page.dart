import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/choice_pills.dart';
import '../../../../core/widgets/device_visuals.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/weekday_picker.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc, DevicesStateX;
import '../../../devices/presentation/widgets/device_picker_sheet.dart';
import '../../domain/entities/smart_scene.dart';
import '../../domain/usecases/scene_action_capabilities.dart';
import '../bloc/scenes_bloc.dart';
import '../widgets/action_editor_sheet.dart';
import '../widgets/scene_text.dart';

/// The smart action builder: a name, a trigger (a time on chosen days, or
/// manual) and a list of device steps.
class SceneEditorPage extends StatefulWidget {
  final SmartScene? scene;

  const SceneEditorPage({super.key, this.scene});

  @override
  State<SceneEditorPage> createState() => _SceneEditorPageState();
}

class _SceneEditorPageState extends State<SceneEditorPage> {
  late final _name = TextEditingController(text: widget.scene?.name ?? '');
  late bool _timed = widget.scene?.trigger != null || widget.scene == null;
  late ClockTime _time = widget.scene?.trigger?.time ?? const ClockTime(7, 0);
  late Set<int> _days = widget.scene?.trigger?.weekdays ?? {7, 1, 2, 3, 4};
  late final List<SceneAction> _actions = [...?widget.scene?.actions];

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _addAction() async {
    final devices = context.read<DevicesBloc>().state;
    final picked = await showDevicePicker(
      context,
      title: t.scenes.addAction,
      filter: (e) => SceneActionCapabilities(e).availableTypes.isNotEmpty,
    );
    if (picked == null || picked.isEmpty || !mounted) return;
    final entity = devices.entity(picked.single);
    if (entity == null) return;
    final action = await showActionEditor(context, entity);
    if (action != null) setState(() => _actions.add(action));
  }

  Future<void> _editAction(int index) async {
    final entity = context.read<DevicesBloc>().state.entity(
      _actions[index].entityId,
    );
    if (entity == null) return;
    final action = await showActionEditor(
      context,
      entity,
      initial: _actions[index],
    );
    if (action != null) setState(() => _actions[index] = action);
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty || _actions.isEmpty) {
      showAppSnack(context, name.isEmpty ? t.scenes.name : t.scenes.noActions);
      return;
    }
    final scene = SmartScene(
      id: widget.scene?.id ?? SmartScene.newId(DateTime.now()),
      name: name,
      enabled: widget.scene?.enabled ?? true,
      trigger: _timed ? SceneTrigger(time: _time, weekdays: _days) : null,
      actions: _actions,
    );
    context.read<ScenesBloc>().add(ScenesEvent.save(scene));
  }

  @override
  Widget build(BuildContext context) {
    final devices = context.watch<DevicesBloc>().state;
    return BlocListener<ScenesBloc, ScenesState>(
      listener: (context, state) {
        switch (state) {
          case Saved():
            showAppSnack(context, t.scenes.saved);
            context.pop();
          case ErrorMessage(:final error):
            showAppSnack(context, t.common.error(message: error));
          default:
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.scene == null ? t.scenes.create : t.scenes.edit),
          actions: [
            if (widget.scene != null)
              IconButton(
                tooltip: t.common.delete,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.danger,
                ),
                onPressed: () {
                  context.read<ScenesBloc>().add(
                    ScenesEvent.delete(widget.scene!),
                  );
                  context.pop();
                },
              ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.gutter),
            child: BlocBuilder<ScenesBloc, ScenesState>(
              builder: (context, state) => FilledButton(
                onPressed: state is Loading ? null : _save,
                child: Text(t.common.save),
              ),
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            0,
            AppSpacing.marginMobile,
            AppSpacing.xl,
          ),
          children: [
            SectionLabel(t.scenes.name),
            TextField(
              controller: _name,
              decoration: InputDecoration(hintText: t.scenes.nameHint),
            ),
            SectionLabel(t.scenes.trigger),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ChoicePills<bool>(
                    values: const [true, false],
                    selected: {_timed},
                    icon: (timed) => timed
                        ? Icons.schedule_rounded
                        : Icons.touch_app_rounded,
                    label: (timed) => timed ? t.scenes.atTime : t.scenes.manual,
                    onTap: (timed) => setState(() => _timed = timed),
                  ),
                  if (_timed) ...[
                    const SizedBox(height: AppSpacing.gutter),
                    InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay(
                            hour: _time.hour,
                            minute: _time.minute,
                          ),
                          builder: (context, child) => MediaQuery(
                            data: MediaQuery.of(
                              context,
                            ).copyWith(alwaysUse24HourFormat: true),
                            child: child!,
                          ),
                        );
                        if (picked != null) {
                          setState(
                            () => _time = ClockTime(picked.hour, picked.minute),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.base,
                        ),
                        child: Row(
                          children: [
                            Text(t.timers.at, style: AppTextStyles.label),
                            const Spacer(),
                            Text(
                              _time.hhmm,
                              textDirection: TextDirection.ltr,
                              style: AppTextStyles.headline.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    WeekdayPicker(
                      selected: _days,
                      onChanged: (d) => setState(() => _days = d),
                    ),
                  ],
                ],
              ),
            ),
            SectionLabel(t.scenes.actions),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: _actions.length,
              onReorder: (from, to) => setState(() {
                final item = _actions.removeAt(from);
                _actions.insert(to > from ? to - 1 : to, item);
              }),
              itemBuilder: (context, i) {
                final action = _actions[i];
                final entity = devices.entity(action.entityId);
                final kind = devices.kindOf(action.entityId);
                final detail = sceneActionDetail(action);
                return Padding(
                  key: ObjectKey(action),
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: AppCard(
                    onTap: () => _editAction(i),
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.gutter,
                      AppSpacing.sm,
                      AppSpacing.xs,
                      AppSpacing.sm,
                    ),
                    child: Row(
                      children: [
                        ReorderableDragStartListener(
                          index: i,
                          child: const Icon(
                            Icons.drag_indicator_rounded,
                            color: AppColors.inkTertiary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Icon(
                          DeviceVisuals.icon(kind),
                          color: DeviceVisuals.accent(kind),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entity?.friendlyName ?? action.entityId,
                                style: AppTextStyles.label,
                              ),
                              Text(
                                [
                                  sceneActionTypeLabel(action.type),
                                  if (detail.isNotEmpty) detail,
                                ].join(' · '),
                                style: AppTextStyles.labelSm,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: t.common.delete,
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () => setState(() => _actions.removeAt(i)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm + 4),
                ),
              ),
              onPressed: _addAction,
              icon: const Icon(Icons.add_rounded),
              label: Text(t.scenes.addAction),
            ),
          ],
        ),
      ),
    );
  }
}
