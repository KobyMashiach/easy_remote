import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/weekday_picker.dart';
import '../../domain/entities/timer_program.dart';
import '../bloc/programs_bloc.dart';
import '../pages/program_editor_page.dart';

/// The weekly programs ("Shabbat") at the top of the smart actions: each
/// with its switch, a tap to edit, and a button for a new one.
class ProgramsSection extends StatelessWidget {
  const ProgramsSection({super.key});

  static String daysText(Set<int> days) => [
    for (final d in const [7, 1, 2, 3, 4, 5, 6])
      if (days.contains(d)) WeekdayPicker.label(d),
  ].join(' ');

  void _open(BuildContext context, [TimerProgram? program]) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ProgramEditorPage(program: program),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProgramsBloc, ProgramsState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            0,
            AppSpacing.marginMobile,
            AppSpacing.gutter,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(t.programs.section, style: AppTextStyles.title),
                  ),
                  TextButton.icon(
                    onPressed: () => _open(context),
                    icon: const Icon(Icons.add_rounded),
                    label: Text(t.programs.create),
                  ),
                ],
              ),
              if (state.programs.isEmpty)
                Text(t.programs.sectionHint, style: AppTextStyles.labelSm),
              for (final p in state.programs)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: AppCard(
                    onTap: () => _open(context, p),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(
                              alpha: p.enabled ? 0.12 : 0.05,
                            ),
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Icon(
                            Icons.event_repeat_rounded,
                            color: p.enabled
                                ? AppColors.primary
                                : AppColors.inkTertiary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutter),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: AppTextStyles.title.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                t.programs.summary(
                                  days: daysText(p.weekdays),
                                  n: p.entries.length,
                                ),
                                style: AppTextStyles.labelSm,
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: p.enabled,
                          onChanged: (v) => context.read<ProgramsBloc>().add(
                            ProgramsEvent.setEnabled(p, v),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
