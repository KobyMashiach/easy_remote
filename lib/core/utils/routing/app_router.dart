import 'package:go_router/go_router.dart';

import '../../../features/connection/presentation/pages/connection_page.dart';
import '../../../features/devices/presentation/pages/device_control_page.dart';
import '../../../features/dashboard/presentation/pages/hub_page.dart';
import '../../../features/energy/presentation/pages/energy_page.dart';
import '../../../features/navigation/presentation/pages/main_nav_bar.dart';
import '../../../features/smart_scenes/domain/entities/smart_scene.dart';
import '../../../features/smart_scenes/presentation/pages/scene_editor_page.dart';
import 'routing.dart';

GoRouter buildRouter({required bool configured}) => GoRouter(
  initialLocation: configured ? Routing.home : Routing.connect,
  // Links from the home-screen widgets (easyremote://device?entity=…) are
  // routed by HomeWidgetLaunch; anything else unknown lands on home.
  onException: (_, _, router) => router.go(Routing.home),
  routes: [
    GoRoute(
      path: Routing.connect,
      name: Routing.connect,
      builder: (context, state) => const ConnectionPage(),
    ),
    GoRoute(
      path: Routing.home,
      name: Routing.home,
      builder: (context, state) => const MainNavBar(),
      routes: [
        GoRoute(
          path: Routing.device,
          name: Routing.device,
          builder: (context, state) => DeviceControlPage(
            entityId: state.uri.queryParameters['entity'] ?? '',
          ),
        ),
        GoRoute(
          path: '${Routing.hub}/:cardId',
          name: Routing.hub,
          builder: (context, state) =>
              HubPage(cardId: state.pathParameters['cardId']!),
        ),
        GoRoute(
          path: Routing.energy,
          name: Routing.energy,
          builder: (context, state) =>
              EnergyPage(sensorId: state.uri.queryParameters['sensor']),
        ),
        GoRoute(
          path: Routing.sceneEditor,
          name: Routing.sceneEditor,
          builder: (context, state) =>
              SceneEditorPage(scene: state.extra as SmartScene?),
        ),
      ],
    ),
  ],
);
