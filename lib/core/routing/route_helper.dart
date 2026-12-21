import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

/// Application GoRouter configuration.
/// Register new feature routes here and keep names matching `Routes`.
abstract class RouteHelper {
  RouteHelper._();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.initial,
    routes: [
      GoRoute(
        path: Routes.initial,
        name: Routes.initial,
        builder: (context, state) => const _InitialPlaceholderScreen(),
      ),
    ],
  );
}

class _InitialPlaceholderScreen extends StatelessWidget {
  const _InitialPlaceholderScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('app_name'.tr())),
      body: Center(child: Text('app_name'.tr())),
    );
  }
}
