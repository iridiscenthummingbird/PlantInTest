import 'package:go_router/go_router.dart';

import '../../presentation/modules/login/module.dart';
import '../../presentation/modules/main/module.dart';
import 'transitions.dart';

class AppRoutes {
  AppRoutes();

  late final mainRoute = GoRoute(
    path: '/main',
    pageBuilder: (context, state) => PageFadeTransition(
      state,
      MainModule.page(),
    ),
  );

  late final loginRoute = GoRoute(
    path: '/login',
    pageBuilder: (context, state) => PageFadeTransition(
      state,
      LoginModule.page(),
    ),
  );

  List<RouteBase> getRoutes() => [
        mainRoute,
        loginRoute,
      ];
}
