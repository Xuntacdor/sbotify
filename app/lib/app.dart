import 'package:flutter/material.dart';

import 'src/features/home/home_shell.dart';
import 'src/theme/app_theme.dart';

class SbotifyApp extends StatelessWidget {
  const SbotifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sbotify',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const HomeShell(),
    );
  }
}
