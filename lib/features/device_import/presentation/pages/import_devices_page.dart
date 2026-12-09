import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/import_source.dart';
import '../widgets/import_texts.dart';
import 'import_flow_page.dart';

/// Where to bring existing devices in from.
class ImportDevicesPage extends StatelessWidget {
  const ImportDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.deviceImport.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          0,
          AppSpacing.marginMobile,
          AppSpacing.xl,
        ),
        children: [
          Text(t.deviceImport.subtitle, style: AppTextStyles.bodySecondary),
          const SizedBox(height: AppSpacing.md),
          for (final source in ImportSource.values) ...[
            AppCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ImportFlowPage(source: source),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Icon(
                      importSourceIcon(source),
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutter),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          importSourceTitle(source),
                          style: AppTextStyles.title.copyWith(fontSize: 16),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          importSourceHint(source),
                          style: AppTextStyles.labelSm,
                        ),
                      ],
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
          ],
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const Icon(
                Icons.admin_panel_settings_outlined,
                size: 18,
                color: AppColors.inkSecondary,
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Text(
                  t.deviceImport.adminNote,
                  style: AppTextStyles.labelSm,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
