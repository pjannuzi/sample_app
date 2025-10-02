import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sample_app/shared/providers/auth_provider.dart';
import 'package:sample_app/ui/screens/home/home_screen.dart';
import 'package:sample_app/ui/screens/login/login_screen.dart';
import 'package:sample_app/ui/screens/settings/settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final isLoggedIn = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    routes: [
      // Rotas públicas
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      // Rotas privadas
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],

    redirect: (context, state) {
      final loggingIn = state.uri.path == '/login';
      final publicRoutes = ['/login'];

      if (!isLoggedIn && !publicRoutes.contains(state.uri.path)) {
        return '/login';
      }

      if (isLoggedIn && loggingIn) {
        return '/home';
      }

      return null;
    },
  );
});
