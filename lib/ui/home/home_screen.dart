import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/components/navigation_bottom.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/core/theme/locale_utils.dart';
import 'package:todo/ui/home/add_task_list.dart';

import 'package:todo/ui/home/tabs/list/list_tab.dart';
import 'package:todo/ui/home/tabs/settings/settings_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> tabs = [ListTab(), SettingsTab()];
  late int indexTab = 0;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppAuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Directionality(
            textDirection: TextDirection.ltr,
            child: Text('${appLocalizations(context).todoTitle}: ${provider.addUser?.fullName} ')),
        actions: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: IconButton(
              onPressed: () {
                provider.logout();
                Navigator.pushReplacementNamed(context, RouteManager.loginRoute);
              },
              icon: Icon(Icons.logout,color: AppColors.wrongColor,),
            ),
          ),
        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showAddTaskButtonSheet();
        },
        child: Icon(Icons.add),
      ),
      body: tabs[indexTab],
      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).colorScheme.inversePrimary,
        shape: CircularNotchedRectangle(),

        notchMargin: 14,
        elevation: 0,

        child: BottomNavigationBar(
          enableFeedback: false,
          onTap: (value) {
            setState(() {
              indexTab = value;
            });
          },
          currentIndex: indexTab,
          items: [
            NavigationBottom(
              iconPath: Icon(Icons.format_list_bulleted_outlined),
              title: '',
            ),
            NavigationBottom(
                iconPath: Icon(Icons.settings_rounded), title: ''),
          ],
        ),
      ),
    );
  }

  void showAddTaskButtonSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(20),
          topEnd: Radius.circular(20),
        )
      ),
      context: context,
      builder: (context) {
        return AddTaskList();
      },
    );
  }
}
