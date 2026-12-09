import 'package:bloc_test/bloc_test.dart';
import 'package:easy_remote/core/utils/i18n/strings.g.dart';
import 'package:easy_remote/features/connection/domain/entities/discovered_server.dart';
import 'package:easy_remote/features/connection/presentation/bloc/server_connection_bloc.dart';
import 'package:easy_remote/features/connection/presentation/pages/connection_page.dart';
import 'package:easy_remote/features/connection/presentation/pages/token_guide_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockConnectionBloc extends MockBloc<ServerConnectionEvent, ServerConnectionState>
    implements ServerConnectionBloc {}

const _server = DiscoveredServer(name: 'הבית', baseUrl: 'http://192.168.1.10:8123');

Future<_MockConnectionBloc> _pump(WidgetTester tester, List<ServerConnectionState> states) async {
  LocaleSettings.setLocale(AppLocale.he);
  final bloc = _MockConnectionBloc();
  when(() => bloc.config).thenReturn(null);
  whenListen(bloc, Stream.fromIterable(states), initialState: const ServerConnectionState.initial(null));

  await tester.binding.setSurfaceSize(const Size(430, 1400));
  await tester.pumpWidget(
    // As in the app, the bloc sits above the navigator, so the token guide
    // pushed over the page sees it too.
    BlocProvider<ServerConnectionBloc>.value(
      value: bloc,
      child: const MaterialApp(
        home: Directionality(textDirection: TextDirection.rtl, child: ConnectionPage()),
      ),
    ),
  );
  await tester.pump();
  return bloc;
}

void main() {
  testWidgets('one server found at home: goes straight to username + password', (tester) async {
    final bloc = await _pump(tester, const [
      ServerConnectionState.searching(null),
      ServerConnectionState.discovered(null, [_server]),
    ]);

    verify(() => bloc.add(const ServerConnectionEvent.discover())).called(1);
    expect(find.text(_server.baseUrl), findsOneWidget);
    expect(find.text(t.connection.username), findsOneWidget);
    expect(find.text(t.connection.password), findsOneWidget);
    expect(find.text(t.connection.haveToken), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'koby');
    await tester.enterText(find.byType(TextField).at(1), 'secret');
    await tester.tap(find.byType(FilledButton));
    verify(
      () => bloc.add(
        const ServerConnectionEvent.signIn(baseUrl: 'http://192.168.1.10:8123', username: 'koby', password: 'secret'),
      ),
    ).called(1);
  });

  testWidgets('nothing found: explains and offers the address field', (tester) async {
    await _pump(tester, const [
      ServerConnectionState.searching(null),
      ServerConnectionState.discovered(null, []),
    ]);

    expect(find.text(t.connection.notFound), findsOneWidget);
    expect(find.text(t.connection.serverAddress), findsOneWidget);
    expect(find.text(t.connection.searchAgain), findsOneWidget);
  });

  testWidgets('two-factor accounts are asked for the code', (tester) async {
    await _pump(tester, const [
      ServerConnectionState.discovered(null, [_server]),
      ServerConnectionState.loading(null),
      ServerConnectionState.needsCode(null),
    ]);

    expect(find.text(t.connection.codeTitle), findsOneWidget);
    expect(find.text(t.connection.verify), findsOneWidget);
  });

  testWidgets('the token guide walks through the steps', (tester) async {
    await _pump(tester, const [
      ServerConnectionState.discovered(null, [_server]),
    ]);
    await tester.tap(find.text(t.connection.haveToken));
    await tester.pumpAndSettle();

    expect(find.text(t.connection.tokenGuideTitle), findsOneWidget);
    for (final step in t.connection.tokenSteps) {
      expect(find.text(step), findsOneWidget);
    }
    expect(find.text(t.connection.openSecurity), findsOneWidget);
    expect(find.text(t.connection.paste), findsOneWidget);
  });

  testWidgets('without Home Assistant: the Smart Life guide and its keys', (tester) async {
    await _pump(tester, const [
      ServerConnectionState.searching(null),
      ServerConnectionState.discovered(null, []),
    ]);
    await tester.tap(find.text(t.connection.noServer));
    await tester.pumpAndSettle();

    expect(find.text(t.connection.tuya.title), findsOneWidget);
    for (final step in t.connection.tuya.steps) {
      expect(find.text(step), findsOneWidget);
    }
    await tester.scrollUntilVisible(find.text(t.connection.tuya.accessSecret), 200);
    expect(find.text(t.connection.tuya.accessId), findsOneWidget);
    expect(find.text(t.connection.tuya.accessSecret), findsOneWidget);
    expect(find.text(t.connection.tuya.regions.centralEurope), findsOneWidget);
  });

  test('recognizes a copied Home Assistant token', () {
    expect(TokenGuidePage.looksLikeToken('eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJ4In0.abc-_123'), isTrue);
    expect(TokenGuidePage.looksLikeToken('hello world'), isFalse);
  });
}
