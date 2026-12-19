import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(
    const ProviderScope(
      child: FootstepsOfTimeApp(),
    ),
  );
}

class FootstepsOfTimeApp extends StatelessWidget {
  const FootstepsOfTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Footsteps of Time',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildDarkTheme(),
      darkTheme: AppTheme.buildDarkTheme(),
      themeMode: ThemeMode.dark,
      routerConfig: appRouter,
    );
  }
}
