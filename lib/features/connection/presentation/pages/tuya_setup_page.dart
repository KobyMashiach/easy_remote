import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/tuya/tuya_region.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../data/models/server_config_model.dart';
import '../bloc/server_connection_bloc.dart';
import '../widgets/connection_widgets.dart';

/// Smart Life without Home Assistant: a guide to making a free Tuya cloud
/// project, linking the Smart Life account to it, and pasting its keys.
///
/// Success is handled by the [ConnectionPage] below, which closes this page.
class TuyaSetupPage extends StatefulWidget {
  const TuyaSetupPage({super.key});

  static String regionLabel(TuyaRegion region) => switch (region) {
    TuyaRegion.centralEurope => t.connection.tuya.regions.centralEurope,
    TuyaRegion.westernEurope => t.connection.tuya.regions.westernEurope,
    TuyaRegion.westernAmerica => t.connection.tuya.regions.westernAmerica,
    TuyaRegion.easternAmerica => t.connection.tuya.regions.easternAmerica,
    TuyaRegion.india => t.connection.tuya.regions.india,
    TuyaRegion.singapore => t.connection.tuya.regions.singapore,
    TuyaRegion.china => t.connection.tuya.regions.china,
  };

  @override
  State<TuyaSetupPage> createState() => _TuyaSetupPageState();
}

class _TuyaSetupPageState extends State<TuyaSetupPage> {
  final _accessId = TextEditingController();
  final _secret = TextEditingController();
  TuyaRegion _region = TuyaRegion.centralEurope;
  bool _attempted = false;

  @override
  void initState() {
    super.initState();
    final config = context.read<ServerConnectionBloc>().config;
    if (config != null && config.isTuya) {
      _accessId.text = config.tuyaAccessId ?? '';
      _region = TuyaRegion.fromBaseUrl(config.localUrl);
    }
  }

  @override
  void dispose() {
    _accessId.dispose();
    _secret.dispose();
    super.dispose();
  }

  void _connect() {
    if (_accessId.text.trim().isEmpty || _secret.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _attempted = true);
    context.read<ServerConnectionBloc>().add(
      ServerConnectionEvent.save(
        ServerConfigModel(
          localUrl: _region.baseUrl,
          token: _secret.text.trim(),
          tuyaAccessId: _accessId.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.connection.tuya.title)),
      body: SafeArea(
        child: BlocBuilder<ServerConnectionBloc, ServerConnectionState>(
          builder: (context, state) {
            final busy = state is Loading;
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.marginMobile),
              children: [
                Text(
                  t.connection.tuya.subtitle,
                  style: AppTextStyles.bodySecondary,
                ),
                const SizedBox(height: AppSpacing.md),
                AppCard(child: NumberedSteps(t.connection.tuya.steps)),
                const SizedBox(height: AppSpacing.sm),
                FilledButton.tonalIcon(
                  onPressed: () => launchUrl(
                    Uri.parse('https://platform.tuya.com'),
                    mode: LaunchMode.externalApplication,
                  ),
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(t.connection.tuya.openPlatform),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(t.connection.tuya.dataCenter, style: AppTextStyles.label),
                const SizedBox(height: AppSpacing.xs),
                DropdownButtonFormField<TuyaRegion>(
                  initialValue: _region,
                  isExpanded: true,
                  items: [
                    for (final r in TuyaRegion.values)
                      DropdownMenuItem(
                        value: r,
                        child: Text(TuyaSetupPage.regionLabel(r)),
                      ),
                  ],
                  onChanged: (r) => setState(() => _region = r ?? _region),
                ),
                const SizedBox(height: AppSpacing.gutter),
                LtrField(
                  label: t.connection.tuya.accessId,
                  controller: _accessId,
                  action: TextInputAction.next,
                ),
                LtrField(
                  label: t.connection.tuya.accessSecret,
                  controller: _secret,
                  obscure: true,
                  action: TextInputAction.done,
                  onSubmitted: (_) => _connect(),
                ),
                if (_attempted)
                  if (state case ErrorMessage(:final error, :final message))
                    ConnectionError(connectionErrorText(error, message)),
                BusyButton(
                  busy: busy,
                  label: t.connection.connect,
                  busyLabel: t.connection.testing,
                  onPressed: _connect,
                ),
                const SizedBox(height: AppSpacing.md),
                _Note(
                  icon: Icons.info_outline_rounded,
                  text: t.connection.tuya.limits,
                ),
                const SizedBox(height: AppSpacing.sm),
                _Note(
                  icon: Icons.autorenew_rounded,
                  text: t.connection.tuya.renew,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Note({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.inkSecondary),
        const SizedBox(width: AppSpacing.base),
        Expanded(child: Text(text, style: AppTextStyles.labelSm)),
      ],
    );
  }
}
