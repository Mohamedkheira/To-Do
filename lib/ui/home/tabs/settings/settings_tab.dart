import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/providers/theme_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';

import 'button_sheet/theme_button.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 25, start: 38, end: 37),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Language', style: Theme.of(context).textTheme.titleLarge),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 18, vertical: 17),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(),
              color: AppColors.whiteColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'English',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Icon(Icons.arrow_drop_down_sharp),
              ],
            ),
          ),
          Text('Theme', style: Theme.of(context).textTheme.titleLarge),
          InkWell(
            onTap: () {
              showThemeButtonSheet(context);
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 18, vertical: 17),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(),
                color: AppColors.whiteColor,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    themeProvider.getThemeTitleChange(),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Icon(Icons.arrow_drop_down_sharp),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showThemeButtonSheet(BuildContext context) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(20),
            topEnd: Radius.circular(20),
          )
      ),
      context: context,
      builder: (context) => ThemeButtonSheet(),
    );
  }
}
