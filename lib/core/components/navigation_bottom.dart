import 'package:flutter/material.dart';

class NavigationBottom extends BottomNavigationBarItem {
  NavigationBottom({
    required String title,
    required Widget iconPath,


}):super(
    icon: iconPath,
    label: title,
  );

}