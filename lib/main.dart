import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/core/providers/theme_provider.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/ui/home/home_screen.dart';
import 'package:todo/ui/login/login_screen.dart';
import 'package:todo/ui/register/register_screen.dart';
import 'package:todo/ui/splash/splash_screen.dart';

import 'core/theme/theme_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // --> App to build because
  // var sharedPreferences = await SharedPreferences.getInstance();
  runApp(
    MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ThemeProvider(),
          ),
        ],
        child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
  ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.currentTheme,
      routes: {
        RouteManager.splashRoute: (_) => SplashScreen(),
        RouteManager.homeRoute: (_) => HomeScreen(),
        RouteManager.registerRoute: (_) => RegisterScreen(),
        RouteManager.loginRoute: (_) => LoginScreen(),
      },
      initialRoute: RouteManager.registerRoute,
    );
  }
}
