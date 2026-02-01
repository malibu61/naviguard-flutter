import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/route_provider.dart';
import 'providers/navtex_provider.dart';
import 'providers/analysis_provider.dart';
import 'screens/home_screen.dart';
import 'utils/theme.dart';

void main() {
  // ⚠️ SADECE DEVELOPMENT İÇİN - Production'da kaldır!
  // HTTPS localhost sertifika hatalarını bypass eder
  HttpOverrides.global = MyHttpOverrides();
  
  runApp(const MyApp());
}

// Development için HTTPS bypass
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RouteProvider()),
        ChangeNotifierProvider(create: (_) => NavtexProvider()),
        ChangeNotifierProvider(create: (_) => AnalysisProvider()),
      ],
      child: MaterialApp(
        title: 'NaviGuard',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
