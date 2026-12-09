import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../connection/presentation/bloc/server_connection_bloc.dart'
    as connection;
import '../../../connection/presentation/widgets/connection_widgets.dart';
import '../../data/datasources/home_share_codec.dart';
import '../bloc/home_share_bloc.dart';

/// Joins a home someone shared: paste their message (it is picked up from
/// the clipboard by itself) and this phone is set up the same.
///
/// Connecting is the [ConnectionPage]'s below, which closes this page.
class JoinHomePage extends StatelessWidget {
  const JoinHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BlocProvider(
      create: HomeShareBloc.fromContext,
      child: _JoinHomeView(),
    );
  }
}

class _JoinHomeView extends StatefulWidget {
  const _JoinHomeView();

  @override
  State<_JoinHomeView> createState() => _JoinHomeViewState();
}

class _JoinHomeViewState extends State<_JoinHomeView>
    with WidgetsBindingObserver {
  final _text = TextEditingController();
  bool _connecting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _paste(auto: true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _text.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _text.text.isEmpty) {
      _paste(auto: true);
    }
  }

  Future<void> _paste({bool auto = false}) async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text ?? '';
    if (!mounted || (auto && !HomeShareCodec.contains(text))) return;
    setState(() => _text.text = text);
  }

  void _join() {
    if (!HomeShareCodec.contains(_text.text)) return;
    FocusScope.of(context).unfocus();
    context.read<HomeShareBloc>().add(HomeShareEvent.join(_text.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeShareBloc, HomeShareState>(
      listener: (context, state) {
        if (state case Joined(:final config)) {
          setState(() => _connecting = true);
          context.read<connection.ServerConnectionBloc>().add(
            connection.ServerConnectionEvent.save(config),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(t.share.joinTitle)),
        body: SafeArea(
          child:
              BlocBuilder<
                connection.ServerConnectionBloc,
                connection.ServerConnectionState
              >(
                builder: (context, connectionState) {
                  final shareState = context.watch<HomeShareBloc>().state;
                  final busy =
                      shareState is Loading ||
                      connectionState is connection.Loading;
                  final valid = HomeShareCodec.contains(_text.text);
                  return ListView(
                    padding: const EdgeInsets.all(AppSpacing.marginMobile),
                    children: [
                      Text(
                        t.share.joinSubtitle,
                        style: AppTextStyles.bodySecondary,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppCard(
                        child: TextField(
                          controller: _text,
                          minLines: 3,
                          maxLines: 6,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: t.share.pasteHint,
                            border: InputBorder.none,
                            suffixIcon: IconButton(
                              tooltip: t.connection.paste,
                              icon: const Icon(Icons.content_paste_rounded),
                              onPressed: _paste,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (shareState is ErrorMessage)
                        ConnectionError(t.share.badCode),
                      if (_connecting)
                        if (connectionState case connection.ErrorMessage(
                          :final error,
                          :final message,
                        ))
                          ConnectionError(connectionErrorText(error, message)),
                      BusyButton(
                        busy: busy,
                        label: t.share.join,
                        busyLabel: t.connection.testing,
                        onPressed: valid ? _join : null,
                      ),
                    ],
                  );
                },
              ),
        ),
      ),
    );
  }
}
