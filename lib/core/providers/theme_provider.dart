import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/core/theme/locale_utils.dart';

class ThemeProvider extends ChangeNotifier {
  late ThemeMode currentTheme;
  static const themeKey = 'theme';

  final SharedPreferences prefs;

  ThemeProvider(this.prefs) {
    readSavedTheme();
  }

  void getChangeTheme(ThemeMode newTheme) {
    currentTheme = newTheme;
    notifyListeners();
    savedTheme();
  }

  void readSavedTheme() async {
    var isDark = prefs.getBool(themeKey) ?? false;
    currentTheme = isDark ? ThemeMode.light : ThemeMode.dark;
  }

  void savedTheme() async {
    await prefs.setBool(themeKey, isDarkEnabled());
  }

  bool isDarkEnabled() {
    return currentTheme == ThemeMode.dark;
  }

  String getThemeTitleChange(BuildContext context) {
    return currentTheme == ThemeMode.light
        ? appLocalizations(context).light
        : appLocalizations(context).dark;
  }

  static ThemeProvider get(BuildContext context) {
    return Provider.of<ThemeProvider>(context);
  }

  // static ThemeProvider get(BuildContext context){
  //   return Provider.of<ThemeProvider>(context);
  // }
}
