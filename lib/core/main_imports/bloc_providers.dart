import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

import '../../features/connection/presentation/bloc/server_connection_bloc.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../features/devices/presentation/bloc/devices_bloc.dart';
import '../../features/home_widgets/presentation/bloc/home_widgets_bloc.dart';
import '../../features/smart_scenes/presentation/bloc/scenes_bloc.dart';
import '../../features/timer_programs/presentation/bloc/programs_bloc.dart';

List<SingleChildWidget> buildBlocProviders() {
  return [
    BlocProvider(
      lazy: false,
      create: (context) =>
          ServerConnectionBloc.fromContext(context)
            ..add(const ServerConnectionEvent.init()),
    ),
    BlocProvider(
      lazy: false,
      create: (context) =>
          DevicesBloc.fromContext(context)..add(const DevicesEvent.init()),
    ),
    BlocProvider(
      create: (context) =>
          DashboardBloc.fromContext(context)..add(const DashboardEvent.init()),
    ),
    BlocProvider(
      create: (context) =>
          ScenesBloc.fromContext(context)..add(const ScenesEvent.init()),
    ),
    BlocProvider(
      create: (context) =>
          ProgramsBloc.fromContext(context)..add(const ProgramsEvent.init()),
    ),
    BlocProvider(
      lazy: false,
      create: (context) =>
          HomeWidgetsBloc.fromContext(context)
            ..add(const HomeWidgetsEvent.init()),
    ),
  ];
}
