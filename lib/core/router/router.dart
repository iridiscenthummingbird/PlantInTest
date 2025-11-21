import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

import '../../services/auth_service.dart';
import 'routes.dart';

@singleton
class AppRouter {
  final AuthService _authService;

  final navigatorState = ValueNotifier<GoRouterState?>(null);
  final rootNavigator = GlobalKey<NavigatorState>();
  final homeNavigator = GlobalKey<NavigatorState>();
  late final routes = AppRoutes();

  AppRouter(
    this._authService,
  );

  BuildContext? get rootContext => rootNavigator.currentContext;

  late final GoRouter router = GoRouter(
    redirect: _redirect,
    navigatorKey: rootNavigator,
    routes: routes.getRoutes(),
    refreshListenable: _authService,
  );

  String? _redirect(
    BuildContext context,
    GoRouterState state,
  ) {
    final isAuthorized = _authService.isAuthorized;

    if (isAuthorized) {
      return routes.mainRoute.path;
    } else {
      return routes.loginRoute.path;
    }
  }
}
