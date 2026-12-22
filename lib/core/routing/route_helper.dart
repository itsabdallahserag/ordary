import 'package:go_router/go_router.dart';

import '../../features/language/ui/screens/language_selection_screen.dart';
import '../../features/splash/ui/screens/splash_screen.dart';
import 'routes.dart';

/// Application GoRouter configuration.
/// Register new feature routes here and keep names matching `Routes`.
abstract class RouteHelper {
  RouteHelper._();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        name: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.languageSelection,
        name: Routes.languageSelection,
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
    ],
  );
}
