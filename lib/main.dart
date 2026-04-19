import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'pages/splash_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AftemCamApp());
}

class AftemCamApp extends StatelessWidget {
  const AftemCamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AFTEM CAM Mobile',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const SplashPage(),
    );
  }
}
