// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saku_beasiswa/core/navigation/app_router.dart';
import 'package:saku_beasiswa/core/theme/app_theme.dart';
import 'package:saku_beasiswa/features/profile/application/database_seeder.dart';
import 'package:saku_beasiswa/features/discovery/infrastructure/providers/discovery_providers.dart';

Future<void> main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Create a ProviderContainer to access providers before the app is running
  final container = ProviderContainer();

  try {
    // Initialize core scholarships
    final scholarshipRepo = container.read(scholarshipRepositoryProvider);
    await scholarshipRepo.initializeCoreScholarships();

    // Seed other necessary data if needed (e.g., profile)
    final seeder = container.read(databaseSeederProvider);
    await seeder.seedDatabaseIfEmpty();
  } catch (e) {
    debugPrint('Failed to initialize database: $e');
  }

  // Run the app
  runApp(
    ProviderScope(
      parent: container,
      child: const MyApp(),
    ),
  );
}

// Extend from ConsumerWidget to access providers
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {


    // Watch the router provider
    final router = ref.watch(goRouterProvider);

    // Use MaterialApp.router to integrate GoRouter
    return MaterialApp.router(
      title: 'Saku Beasiswa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      // Pass the router configuration
      routerConfig: router,
    );
  }
}
