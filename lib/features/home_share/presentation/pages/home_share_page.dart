import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../bloc/home_share_bloc.dart';

/// Shares this home: one message carries the connection, the rooms, the
/// cards and the widgets, for another phone to look and work the same.
class HomeSharePage extends StatelessWidget {
  const HomeSharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeShareBloc.fromContext(context)
            ..add(const HomeShareEvent.createCode()),
      child: const _HomeShareView(),
    );
  }
}

class _HomeShareView extends StatelessWidget {
  const _HomeShareView();

  String _message(String code) => '${t.share.messageIntro}\n\n$code';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.share.title)),
      body: SafeArea(
        child: BlocBuilder<HomeShareBloc, HomeShareState>(
          builder: (context, state) {
            final code = state is Code ? state.code : null;
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.marginMobile),
              children: [
                Text(t.share.subtitle, style: AppTextStyles.bodySecondary),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.share.whatTitle, style: AppTextStyles.label),
                      const SizedBox(height: AppSpacing.xs),
                      for (final line in t.share.what)
                        Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.xs),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_rounded,
                                size: 18,
                                color: AppColors.success,
                              ),
                              const SizedBox(width: AppSpacing.base),
                              Expanded(
                                child: Text(line, style: AppTextStyles.body),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppCard(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  shadows: const [],
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lock_outline_rounded,
                        color: AppColors.warning,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(t.share.warning, style: AppTextStyles.body),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                if (state is ErrorMessage)
                  Text(
                    t.common.error(message: state.error),
                    style: AppTextStyles.bodySecondary,
                  ),
                FilledButton.icon(
                  onPressed: code == null
                      ? null
                      : () => SharePlus.instance.share(
                          ShareParams(
                            text: _message(code),
                            subject: t.share.title,
                          ),
                        ),
                  icon: const Icon(Icons.ios_share_rounded),
                  label: Text(t.share.send),
                ),
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  onPressed: code == null
                      ? null
                      : () async {
                          await Clipboard.setData(
                            ClipboardData(text: _message(code)),
                          );
                          if (context.mounted) {
                            showAppSnack(context, t.share.copied);
                          }
                        },
                  icon: const Icon(Icons.copy_rounded),
                  label: Text(t.share.copy),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(t.share.updates, style: AppTextStyles.labelSm),
              ],
            );
          },
        ),
      ),
    );
  }
}
