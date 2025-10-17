import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  late String currentLanguage;
  static const String keyLang = 'lang';

  late SharedPreferences prefs;

  LocaleProvider(this.prefs) {
    readSavedLocale();
  }

  void getChangeLanguage(String newLanguage) {
    currentLanguage = newLanguage;
    notifyListeners();
    saveData();
  }

  void readSavedLocale() async {
    currentLanguage = prefs.getString(keyLang) ?? 'en';
  }

  void saveData() async {
    await prefs.setString(keyLang, currentLanguage);
  }

  String getLocalChange() {
    return currentLanguage == 'en' ? "English" : "العربية";
  }

  static LocaleProvider get(BuildContext context) {
    return Provider.of<LocaleProvider>(context);
  }
}
