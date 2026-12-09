import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../data/models/server_config_model.dart';
import '../bloc/server_connection_bloc.dart';
import '../widgets/connection_widgets.dart';

/// Connecting with a Long-Lived Access Token made by hand, step by step:
/// a button opens the right page in Home Assistant, and when the user comes
/// back with the token copied, it is pasted for them.
///
/// Success is handled by the [ConnectionPage] below, which closes this page.
class TokenGuidePage extends StatefulWidget {
  final String baseUrl;

  const TokenGuidePage({super.key, required this.baseUrl});

  /// Home Assistant tokens are JWTs: three base64url parts, the first `eyJ`.
  static bool looksLikeToken(String text) =>
      RegExp(r'^eyJ[\w-]+\.[\w-]+\.[\w-]+$').hasMatch(text.trim());

  @override
  State<TokenGuidePage> createState() => _TokenGuidePageState();
}

class _TokenGuidePageState extends State<TokenGuidePage>
    with WidgetsBindingObserver {
  final _token = TextEditingController();
  final _remote = TextEditingController();
  bool _attempted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _remote.text = context.read<ServerConnectionBloc>().config?.remoteUrl ?? '';
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _token.dispose();
    _remote.dispose();
    super.dispose();
  }

  /// Back from the browser: pick up the token the user just copied.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _token.text.trim().isEmpty) {
      _paste(auto: true);
    }
  }

  Future<void> _paste({bool auto = false}) async {
    final text =
        (await Clipboard.getData(Clipboard.kTextPlain))?.text?.trim() ?? '';
    if (!mounted) return;
    if (auto && !TokenGuidePage.looksLikeToken(text)) return;
    if (text.isEmpty) return;
    setState(() => _token.text = text);
    if (auto) showAppSnack(context, t.connection.tokenPasted);
  }

  Future<void> _openSecurityPage() async {
    final uri = Uri.tryParse('${widget.baseUrl}/profile/security');
    if (uri == null ||
        !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) showAppSnack(context, t.connection.errors.unreachable);
    }
  }

  void _connect() {
    if (_token.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _attempted = true);
    final remote = _remote.text.trim();
    context.read<ServerConnectionBloc>().add(
      ServerConnectionEvent.save(
        ServerConfigModel(
          localUrl: widget.baseUrl,
          remoteUrl: remote.isEmpty ? null : remote,
          token: _token.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.connection.tokenGuideTitle)),
      body: SafeArea(
        child: BlocBuilder<ServerConnectionBloc, ServerConnectionState>(
          builder: (context, state) {
            final busy = state is Loading;
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.marginMobile),
              children: [
                Text(
                  t.connection.tokenGuideSubtitle,
                  style: AppTextStyles.bodySecondary,
                ),
                const SizedBox(height: AppSpacing.md),
                AppCard(child: NumberedSteps(t.connection.tokenSteps)),
                const SizedBox(height: AppSpacing.sm),
                FilledButton.tonalIcon(
                  onPressed: _openSecurityPage,
                  icon: const Icon(Icons.open_in_new_rounded, size: 18),
                  label: Text(t.connection.openSecurity),
                ),
                const SizedBox(height: AppSpacing.md),
                LtrField(
                  label: t.connection.token,
                  controller: _token,
                  hint: 'eyJhbGciOi…',
                  obscure: true,
                  suffix: TextButton(
                    onPressed: _paste,
                    child: Text(t.connection.paste),
                  ),
                ),
                Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    childrenPadding: EdgeInsets.zero,
                    title: Text(
                      t.connection.advanced,
                      style: AppTextStyles.label,
                    ),
                    initiallyExpanded: _remote.text.isNotEmpty,
                    children: [
                      LtrField(
                        label: t.connection.remoteUrl,
                        controller: _remote,
                        hint: t.connection.remoteHint,
                        keyboard: TextInputType.url,
                      ),
                      NumberedSteps(t.connection.remoteHelp),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (_attempted)
                  if (state case ErrorMessage(:final error, :final message))
                    ConnectionError(connectionErrorText(error, message)),
                BusyButton(
                  busy: busy,
                  label: t.connection.connect,
                  busyLabel: t.connection.testing,
                  onPressed: _connect,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  t.connection.remoteAuto,
                  style: AppTextStyles.labelSm.copyWith(
                    color: AppColors.inkSecondary,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
