//lib/core/navigation/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/discovery/presentation/screens/discovery_screen.dart';
import '../../features/discovery/presentation/screens/scholarship_detail_screen.dart';
import '../../features/planner/presentation/screens/planner_screen.dart';
import '../../features/profile/presentation/screens/profile_setup_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/test_scores_screen.dart';
import '../widgets/main_scaffold.dart';
import '../widgets/placeholder_screen.dart';

part 'app_router.g.dart';

// Global keys for navigation
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _discoveryShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'discovery');
final _plannerShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'planner');
final _profileShellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

@riverpod
GoRouter goRouter(Ref ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',
    routes: [
      // Main app shell with bottom navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScaffold(navigationShell: navigationShell);
        },
        branches: [
          // Home tab
          StatefulShellBranch(
            navigatorKey: _homeShellNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          
          // Discovery tab
          StatefulShellBranch(
            navigatorKey: _discoveryShellNavigatorKey,
            routes: [
              GoRoute(
                path: '/discovery',
                name: 'discovery',
                builder: (context, state) => const DiscoveryScreen(),
                routes: [
                  // Scholarship detail screen - nested under discovery
                  GoRoute(
                    path: 'scholarship/:id',
                    name: 'scholarship-detail',
                    builder: (context, state) {
                      final scholarshipId = state.pathParameters['id'] ?? '';
                      return ScholarshipDetailScreen(scholarshipId: scholarshipId);
                    },
                  ),
                ],
              ),
            ],
          ),
          
          // Planner tab
          StatefulShellBranch(
            navigatorKey: _plannerShellNavigatorKey,
            routes: [
              GoRoute(
                path: '/planner',
                name: 'planner',
                builder: (context, state) => const PlannerScreen(),
              ),
            ],
          ),
          
          // Profile tab
          StatefulShellBranch(
            navigatorKey: _profileShellNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfileSetupScreen(),
              ),
            ],
          ),
        ],
      ),
      
      // Full-screen routes that hide bottom navigation
      GoRoute(
        path: '/edit-profile',
        name: 'edit-profile',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/test-scores',
        name: 'test-scores',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const TestScoresScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Settings',
          message: 'Settings feature coming soon!',
        ),
      ),
      GoRoute(
        path: '/help',
        name: 'help',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(
          title: 'Help & Support',
          message: 'Help & Support feature coming soon!',
        ),
      ),
      GoRoute(
        path: '/about',
        name: 'about',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(
          title: 'About',
          message: 'About feature coming soon!',
        ),
      ),
    ],
  );
}
