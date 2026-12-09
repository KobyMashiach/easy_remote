import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'core/backend/active_backend.dart';
import 'core/di/injector.dart';
import 'core/hive/adapters_controller.dart';
import 'core/home_widgets/home_widget_launch.dart';
import 'core/home_widgets/home_widget_store.dart';
import 'core/main_imports/bloc_providers.dart';
import 'core/main_imports/repository_providers.dart';
import 'core/styles/app_theme.dart';
import 'core/utils/i18n/strings.g.dart';
import 'core/utils/routing/app_router.dart';
import 'features/connection/data/datasources/connection_local_data_source.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.he);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Hive.initFlutter();
  await AdaptersController.registerAdapters();
  await Injector().init();
  await HomeWidgetStore().init();

  final config = await ConnectionLocalDataSourceImpl().getConfig();
  final configured = config != null;
  if (config?.isTuya ?? false) ActiveBackend.current.value = HomeBackend.tuya;
  final router = buildRouter(configured: configured);
  await HomeWidgetLaunch.listen(router);

  runApp(
    TranslationProvider(
      child: MultiRepositoryProvider(
        providers: buildRepositoryProviders(Injector()),
        child: MultiBlocProvider(
          providers: buildBlocProviders(),
          child: EasyRemoteApp(router: router),
        ),
      ),
    ),
  );
}

class EasyRemoteApp extends StatelessWidget {
  final GoRouter router;

  const EasyRemoteApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: t.app.name,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
      locale: const Locale('he', 'IL'),
      supportedLocales: const [Locale('he', 'IL'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
    );
  }
}
