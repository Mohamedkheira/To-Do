import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/providers/theme_provider.dart';
import 'package:todo/core/theme/locale_utils.dart';

class ThemeButtonSheet extends StatelessWidget {
  const ThemeButtonSheet({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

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
              themeProvider.getChangeTheme(ThemeMode.light);
            },
            child: themeProvider.isDarkEnabled()
                ? getUnSelectedItem(
                    context,
                    text: appLocalizations(context).light,
                  )
                : getSelectedItem(
                    context,
                    text: appLocalizations(context).light,
                  ),
          ),
          InkWell(
            onTap: () {
              themeProvider.getChangeTheme(ThemeMode.dark);
            },
            child: themeProvider.isDarkEnabled()
                ? getSelectedItem(context, text: appLocalizations(context).dark)
                : getUnSelectedItem(
                    context,
                    text: appLocalizations(context).dark,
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
