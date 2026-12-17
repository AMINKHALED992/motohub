import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/motorcycle.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/motorcycle_details_screen.dart';
import '../screens/add_motorcycle_screen.dart';

class AppRouter {
  static bool isLoggedIn = false;

  static final router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoginRoute =
          state.matchedLocation == '/login';

      if (!AppRouter.isLoggedIn && !isLoginRoute) {
        return '/login';
      }

      if (AppRouter.isLoggedIn && isLoginRoute) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) {
          return LoginScreen(
            onLogin: () {
              AppRouter.isLoggedIn = true;
              context.go('/home');
            },
          );
        },
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) {
          return const HomeScreen();
        },
      ),
      GoRoute(
        path: '/details',
        builder: (context, state) {
          final motorcycle = state.extra as Motorcycle?;

          if (motorcycle == null) {
            return const Scaffold(
              body: Center(
                child: Text('Motorcycle not found'),
              ),
            );
          }

          return MotorcycleDetailsScreen(
            motorcycle: motorcycle,
          );
        },
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) {
          return const FavoritesScreen();
        },
      ),
      GoRoute(
        path: '/add-motorcycle',
        builder: (context, state) {
          return const AddMotorcycleScreen();
        },
      ),
    ],
  );
}
