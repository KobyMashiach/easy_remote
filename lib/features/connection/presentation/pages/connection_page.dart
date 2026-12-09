import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/network/ha_credentials.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../devices/presentation/bloc/devices_bloc.dart'
    show DevicesBloc, DevicesEvent;
import '../../domain/entities/discovered_server.dart';
import '../bloc/server_connection_bloc.dart';
import '../widgets/connection_widgets.dart';
import '../../../dashboard/presentation/bloc/dashboard_bloc.dart'
    show DashboardBloc, DashboardEvent;
import '../../../home_share/presentation/pages/join_home_page.dart';
import '../../../home_widgets/presentation/bloc/home_widgets_bloc.dart'
    show HomeWidgetsBloc, HomeWidgetsEvent;
import 'token_guide_page.dart';
import 'tuya_setup_page.dart';

/// Connecting in as few steps as possible: the app finds Home Assistant on
/// the home network by itself, the user signs in with the username and
/// password they already have, and the app creates its own access token.
/// A token made by hand stays possible, with a guide ([TokenGuidePage]).
class ConnectionPage extends StatefulWidget {
  /// When opened from settings, the page pops back instead of replacing the
  /// stack with home.
  final bool editing;

  const ConnectionPage({super.key, this.editing = false});

  @override
  State<ConnectionPage> createState() => _ConnectionPageState();
}

class _ConnectionPageState extends State<ConnectionPage> {
  final _address = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();

  /// The chosen server's base URL; null while still choosing.
  String? _server;
  List<DiscoveredServer>? _servers;
  bool _manual = false;
  bool _needsCode = false;
  bool _obscure = true;

  /// Errors are shown only for an attempt made on this page, not for one
  /// made on the token guide above it.
  bool _attempted = false;

  @override
  void initState() {
    super.initState();
    final bloc = context.read<ServerConnectionBloc>();
    if (!(bloc.config?.isTuya ?? false)) {
      _address.text = bloc.config?.localUrl ?? '';
    }
    bloc.add(const ServerConnectionEvent.discover());
  }

  @override
  void dispose() {
    _address.dispose();
    _username.dispose();
    _password.dispose();
    _code.dispose();
    super.dispose();
  }

  void _choose(String url) {
    final base = HaCredentials.normalize(
      url.contains('://') ? url : 'http://$url',
    );
    if (base.isEmpty) return;
    setState(() {
      _server = base;
      _needsCode = false;
      _attempted = false;
    });
  }

  void _changeServer() => setState(() {
    _server = null;
    _needsCode = false;
    _attempted = false;
    _code.clear();
  });

  void _signIn() {
    final server = _server;
    if (server == null ||
        _username.text.trim().isEmpty ||
        _password.text.isEmpty) {
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _attempted = true);
    context.read<ServerConnectionBloc>().add(
      ServerConnectionEvent.signIn(
        baseUrl: server,
        username: _username.text,
        password: _password.text,
      ),
    );
  }

  void _submitCode() {
    if (_code.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _attempted = true);
    context.read<ServerConnectionBloc>().add(
      ServerConnectionEvent.submitCode(_code.text),
    );
  }

  Future<void> _openTokenGuide() async {
    final server = _server;
    if (server == null) return;
    setState(() => _attempted = false);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TokenGuidePage(baseUrl: server)),
    );
  }

  Future<void> _openJoin() async {
    setState(() => _attempted = false);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const JoinHomePage()),
    );
  }

  Future<void> _openTuyaSetup() async {
    setState(() => _attempted = false);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const TuyaSetupPage()),
    );
  }

  void _onState(BuildContext context, ServerConnectionState state) {
    switch (state) {
      case Discovered(:final servers):
        setState(() {
          _servers = servers;
          // One server at home (the usual case): skip straight to sign-in.
          if (_server == null && !widget.editing && servers.length == 1) {
            _server = servers.single.baseUrl;
          }
        });
      case NeedsCode():
        setState(() => _needsCode = true);
      case Loaded(:final config) when config != null:
        // Connected, from here or from the token guide above this page.
        final route = ModalRoute.of(context);
        Navigator.of(context).popUntil((r) => r == route);
        context.read<DevicesBloc>().add(const DevicesEvent.refresh());
        // A joined home brought its own rooms, cards and widgets.
        context.read<DashboardBloc>().add(const DashboardEvent.init());
        context.read<HomeWidgetsBloc>().add(const HomeWidgetsEvent.init());
        if (widget.editing) {
          context.pop();
        } else {
          context.go(Routing.home);
        }
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServerConnectionBloc, ServerConnectionState>(
      listenWhen: (previous, current) =>
          current is Discovered ||
          current is NeedsCode ||
          (previous is Loading && current is Loaded),
      listener: _onState,
      builder: (context, state) {
        final server = _server;
        return Scaffold(
          appBar: widget.editing ? AppBar() : null,
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.marginMobile),
              children: [
                if (!widget.editing) const SizedBox(height: AppSpacing.xl),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                  ),
                  child: const Icon(
                    Icons.settings_remote_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(t.connection.title, style: AppTextStyles.headline),
                const SizedBox(height: AppSpacing.xs),
                Text(t.connection.subtitle, style: AppTextStyles.bodySecondary),
                const SizedBox(height: AppSpacing.md),
                if (server == null)
                  ..._serverStep(state)
                else
                  ..._signInStep(state, server),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _serverStep(ServerConnectionState state) {
    final searching = state is Searching;
    final servers = _servers ?? const <DiscoveredServer>[];
    final showManual =
        _manual || (!searching && _servers != null && servers.isEmpty);
    return [
      AppCard(
        color: AppColors.primary.withValues(alpha: 0.06),
        shadows: const [],
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.lightbulb_outline_rounded,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(t.connection.intro, style: AppTextStyles.body),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      if (searching)
        Row(
          children: [
            const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                t.connection.searching,
                style: AppTextStyles.bodySecondary,
              ),
            ),
          ],
        )
      else if (servers.isNotEmpty) ...[
        Text(t.connection.chooseServer, style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.xs),
        for (final s in servers)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: AppCard(
              onTap: () => _choose(s.baseUrl),
              child: Row(
                children: [
                  const Icon(Icons.home_rounded, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.name,
                          style: AppTextStyles.title.copyWith(fontSize: 16),
                        ),
                        Text(
                          s.baseUrl,
                          style: AppTextStyles.labelSm,
                          textDirection: TextDirection.ltr,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.inkSecondary,
                  ),
                ],
              ),
            ),
          ),
      ] else if (_servers != null)
        Text(t.connection.notFound, style: AppTextStyles.bodySecondary),
      if (!searching)
        Wrap(
          spacing: AppSpacing.xs,
          children: [
            TextButton.icon(
              onPressed: () => context.read<ServerConnectionBloc>().add(
                const ServerConnectionEvent.discover(),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(t.connection.searchAgain),
            ),
            if (!showManual)
              TextButton.icon(
                onPressed: () => setState(() => _manual = true),
                icon: const Icon(Icons.edit_rounded, size: 18),
                label: Text(t.connection.manualEntry),
              ),
          ],
        ),
      if (showManual) ...[
        const SizedBox(height: AppSpacing.sm),
        LtrField(
          label: t.connection.serverAddress,
          controller: _address,
          hint: 'http://homeassistant.local:8123',
          keyboard: TextInputType.url,
          action: TextInputAction.go,
          onSubmitted: _choose,
        ),
        FilledButton(
          onPressed: () => _choose(_address.text),
          child: Text(t.common.next),
        ),
      ],
      const SizedBox(height: AppSpacing.lg),
      AppCard(
        onTap: _openJoin,
        child: Row(
          children: [
            const Icon(Icons.group_add_rounded, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.share.joinCta,
                    style: AppTextStyles.title.copyWith(fontSize: 16),
                  ),
                  Text(t.share.joinCtaHint, style: AppTextStyles.labelSm),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_left_rounded,
              color: AppColors.inkSecondary,
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.sm),
      AppCard(
        onTap: _openTuyaSetup,
        child: Row(
          children: [
            const Icon(Icons.cloud_rounded, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.connection.noServer,
                    style: AppTextStyles.title.copyWith(fontSize: 16),
                  ),
                  Text(t.connection.noServerHint, style: AppTextStyles.labelSm),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_left_rounded,
              color: AppColors.inkSecondary,
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _signInStep(ServerConnectionState state, String server) {
    final busy = state is Loading;
    final name =
        _servers?.where((s) => s.baseUrl == server).firstOrNull?.name ??
        'Home Assistant';
    return [
      AppCard(
        child: Row(
          children: [
            const Icon(Icons.home_rounded, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.title.copyWith(fontSize: 16)),
                  Text(
                    server,
                    style: AppTextStyles.labelSm,
                    textDirection: TextDirection.ltr,
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: busy ? null : _changeServer,
              child: Text(t.connection.change),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      if (_needsCode) ...[
        Text(t.connection.codeTitle, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.xs),
        Text(t.connection.codeHint, style: AppTextStyles.bodySecondary),
        const SizedBox(height: AppSpacing.sm),
        LtrField(
          label: t.connection.code,
          controller: _code,
          keyboard: TextInputType.number,
          autofillHints: const [AutofillHints.oneTimeCode],
          action: TextInputAction.done,
          onSubmitted: (_) => _submitCode(),
        ),
      ] else ...[
        Text(t.connection.signInTitle, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.xs),
        Text(t.connection.signInHint, style: AppTextStyles.bodySecondary),
        const SizedBox(height: AppSpacing.sm),
        AutofillGroup(
          child: Column(
            children: [
              LtrField(
                label: t.connection.username,
                controller: _username,
                autofillHints: const [AutofillHints.username],
                action: TextInputAction.next,
              ),
              LtrField(
                label: t.connection.password,
                controller: _password,
                obscure: _obscure,
                autofillHints: const [AutofillHints.password],
                action: TextInputAction.done,
                onSubmitted: (_) => _signIn(),
                suffix: IconButton(
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ],
          ),
        ),
      ],
      if (_attempted)
        if (state case ErrorMessage(:final error, :final message))
          ConnectionError(connectionErrorText(error, message, signIn: true)),
      const SizedBox(height: AppSpacing.base),
      BusyButton(
        busy: busy,
        label: _needsCode ? t.connection.verify : t.connection.connect,
        busyLabel: t.connection.signingIn,
        onPressed: _needsCode ? _submitCode : _signIn,
      ),
      const SizedBox(height: AppSpacing.sm),
      Center(
        child: TextButton.icon(
          onPressed: busy ? null : _openTokenGuide,
          icon: const Icon(Icons.key_rounded, size: 18),
          label: Text(t.connection.haveToken),
        ),
      ),
    ];
  }
}
