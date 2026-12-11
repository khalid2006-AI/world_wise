import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/main_shell.dart';
import '../../features/splash_screen.dart';
import '../../features/login_screen.dart';
import '../../features/home_screen.dart';
import '../../features/explore_screen.dart';
import '../../features/favorites_screen.dart';
import '../../features/profile_screen.dart';
import '../../features/country_details_screen.dart';
import '../../features/quiz_screen.dart';
import '../../providers/auth_provider.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final isLoggedIn = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isAuth = isLoggedIn;
      final isGoingToLogin = state.uri.path == '/login';
      final isSplash = state.uri.path == '/splash';

      if (isSplash) return null;

      if (!isAuth && !isGoingToLogin) {
        return '/login';
      }

      if (isAuth && isGoingToLogin) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainShell(
            location: state.uri.path,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/explore',
            builder: (context, state) => const ExploreScreen(),
          ),
          GoRoute(
            path: '/favorites',
            builder: (context, state) => const FavoritesScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/country/:code',
        builder: (context, state) {
          return CountryDetailsScreen(
            code: state.pathParameters['code']!,
          );
        },
      ),
      GoRoute(
        path: '/quiz',
        builder: (context, state) {
          final code = state.uri.queryParameters['code'];
          return QuizScreen(targetCountryCode: code);
        },
      ),
    ],
  );
});