import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/providers/locale_provider.dart';
import 'package:todo/core/providers/task_provider.dart';
import 'package:todo/core/providers/theme_provider.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/firebase_options.dart';
import 'package:todo/ui/edite/edite_screen.dart';
import 'package:todo/ui/home/home_screen.dart';
import 'package:todo/ui/login/login_screen.dart';
import 'package:todo/ui/register/register_screen.dart';
import 'package:todo/ui/splash/splash_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/theme_app.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // --> App to build because
    await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  var sharedPreferences = await SharedPreferences.getInstance();
  runApp(
    MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => AppAuthProvider(),
          ),
          ChangeNotifierProvider(create: (context) => TaskProvider(),
          ),
          ChangeNotifierProvider(create: (context) => ThemeProvider(sharedPreferences),
          ),
          ChangeNotifierProvider(create: (context) => LocaleProvider(sharedPreferences),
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

  var themeProvider = Provider.of<ThemeProvider>(context);
  var appAuthProvider = Provider.of<AppAuthProvider>(context);
  LocaleProvider localProvider = LocaleProvider.get(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,




      // to do change the language
      locale: Locale(localProvider.currentLanguage),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.currentTheme,
      routes: {
        RouteManager.splashRoute: (_) => SplashScreen(),
        RouteManager.homeRoute: (_) => HomeScreen(),
        RouteManager.registerRoute: (_) => RegisterScreen(),
        RouteManager.loginRoute: (_) => LoginScreen(),
        RouteManager.editeRoute: (_) => EditeScreen(),
      },
      initialRoute: appAuthProvider.isLoggedIn()?RouteManager.homeRoute : RouteManager.loginRoute,
    );
  }
}