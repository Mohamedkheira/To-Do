import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:todo/core/resourses/assets_image.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/ui/home/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(microseconds: 1500),(){
      Navigator.pushReplacementNamed(context, RouteManager.loginRoute);
    });
    return Scaffold(
      body: Center(
        child: Image.asset(AssetsImage.logo, width: 200),
      ).animate().fade(delay: Duration(milliseconds: 2500), begin: 0, end: 1),
    );
  }
}
