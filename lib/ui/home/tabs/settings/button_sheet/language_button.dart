import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/providers/locale_provider.dart';
import 'package:todo/core/providers/theme_provider.dart';
import 'package:todo/core/theme/locale_utils.dart';

class LanguageButtonSheet extends StatelessWidget {
  const LanguageButtonSheet({super.key});

  @override
  Widget build(BuildContext context) {
    LocaleProvider localeProvider = LocaleProvider.get(context);

    return Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSecondary,
        borderRadius: BorderRadiusDirectional.only(
          topEnd: Radius.circular(20),
          topStart: Radius.circular(20),
        ),
      ),
      child: Column(
        spacing: 18,
        children: [
          InkWell(
            onTap: () {
              localeProvider.getChangeLanguage('en');
            },
            child: localeProvider.currentLanguage == 'en'
                ? getSelectedItem(
              context,
              text: appLocalizations(context).englishTitle,
            )
                : getUnSelectedItem(
              context,
              text: appLocalizations(context).englishTitle,
            ),
          ),
          InkWell(
            onTap: () {
              localeProvider.getChangeLanguage('ar');
            },
            child:  localeProvider.currentLanguage == 'en'
                ? getUnSelectedItem(
              context,
              text: appLocalizations(context).arabicTitle,
            )
                : getSelectedItem(
              context,
              text: appLocalizations(context).arabicTitle,
            ),
          ),
        ],
      ),
    );
  }

  Widget getSelectedItem(BuildContext context, {required String text}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: Theme.of(context).textTheme.headlineLarge),
        Icon(Icons.check),
      ],
    );
  }

  Widget getUnSelectedItem(BuildContext context, {required String text}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(text, style: Theme.of(context).textTheme.headlineSmall)],
    );
  }
}
