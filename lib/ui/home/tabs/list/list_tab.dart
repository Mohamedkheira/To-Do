import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/data_base/collcetions/task_collcetion.dart';
import 'package:todo/core/data_base/model/add_task.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/providers/task_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/font_wights.dart';
import 'package:todo/ui/app_data_utils.dart';
import 'package:todo/ui/home/tabs/list/task_list_item.dart';

class ListTab extends StatefulWidget {
  const ListTab({super.key});

  @override
  State<ListTab> createState() => _ListTabState();
}

class _ListTabState extends State<ListTab> {
  List<Task>? tasksList;
  late AppAuthProvider authProvider;
  late TaskProvider taskProvider;
  var selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    authProvider = Provider.of<AppAuthProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    taskProvider = TaskProvider.getInstance(context);
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height*0.06,
              color: AppColors.lightPrimary,
            ),
            Container(
              margin: EdgeInsetsDirectional.only(
                top: 10
              ),
              child: EasyInfiniteDateTimeLine(
                firstDate: DateTime.now(),
              focusDate: selectedDate,
                  lastDate: DateTime.now().add(Duration(days: 365)),
                  showTimelineHeader: false,

                  dayProps: EasyDayProps(

                    todayStyle: DayStyle(
                      monthStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayNumStyle: Theme.of(context).textTheme.labelSmall,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSecondary,
              ),
                    ),
                    activeDayStyle: DayStyle(

                      monthStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayNumStyle: Theme.of(context).textTheme.labelSmall,
                    ),
                    disabledDayStyle: DayStyle(

                      monthStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayNumStyle: Theme.of(context).textTheme.labelSmall,
                    ),

                    inactiveDayStyle: DayStyle(

                      monthStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayStrStyle: Theme.of(context).textTheme.labelSmall,
                      dayNumStyle: Theme.of(context).textTheme.labelSmall,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSecondary,

              ),

                    )
                  ),
                  onDateChange: (selectedDateClick) {
                  // Handle the selected date.
                    setState(() {
                    selectedDate =selectedDateClick;
                    });
                  },
                  ),
            ),
          ],
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot<Task>>(
      stream: taskProvider.taskCollection.listenForTasks(authProvider.authUser?.uid ?? '',selectedDate.dateOnly()),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          // have Error
          return Center(
            child: Column(
              children: [
                Text(
                  'Something Went wrong',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {});
                  },
                  child: Text('try again'),
                ),
              ],
            ),
          );
        }
        // connection in waiting
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        // success --> You have date
        var tasksList = snapshot.data?.docs.map((doc) => doc.data()).toList();
        return Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 33),
          child: tasksList!.isEmpty
              ? Center(
                  child: Text(
                    'Add New Task',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeights.bold
                    ),
                  ),
                )
              : ListView.builder(
                  itemBuilder: (context, index) => TasksListItem(
                    task: tasksList[index],
                    deleteClick: deleteTask,
                  ),
                  itemCount: tasksList.length,
                ),
        );
      },
    ),





          // FutureBuilder<List<Task>>(
          //   future: taskProvider.getAllTasks(authProvider.authUser?.uid ?? '',selectedDate),
          //   builder: (context, snapshot) {
          //     if (snapshot.hasError) {
          //       // have Error
          //       return Center(
          //         child: Column(
          //           children: [
          //             Text(
          //               'Something Went wrong',
          //               style: Theme.of(context).textTheme.titleSmall,
          //             ),
          //             ElevatedButton(
          //               onPressed: () {
          //                 setState(() {});
          //               },
          //               child: Text('try again'),
          //             ),
          //           ],
          //         ),
          //       );
          //     }
          //     // connection in waiting
          //     if (snapshot.connectionState == ConnectionState.waiting) {
          //       return Center(child: CircularProgressIndicator());
          //     }
          //     // success --> You have date
          //     var tasksList = snapshot.data;
          //     return Padding(
          //       padding: EdgeInsetsDirectional.symmetric(horizontal: 33),
          //       child: tasksList!.isEmpty
          //           ? Center(
          //               child: Text(
          //                 'Add New Task',
          //                 style: Theme.of(context).textTheme.titleSmall?.copyWith(
          //                   fontWeight: FontWeights.bold
          //                 ),
          //               ),
          //             )
          //           : ListView.builder(
          //               itemBuilder: (context, index) => TasksListItem(
          //                 task: tasksList[index],
          //                 deleteClick: deleteTask,
          //               ),
          //               itemCount: tasksList.length,
          //             ),
          //     );
          //   },
          // ),
        ),
      ],
    );
  }

  void deleteTask(Task task) {
    showLoadingDialog(context, massage: "Please Wait......");
    try {
      taskProvider.removeTask(authProvider.authUser!.uid, task);
      hideLoading(context);
      setState(() {});
    } catch (e) {
      showMassageDialog(
        context,
        massage: 'something wrong',
        posActionTitle: 'try again',
        posActionButton: () {
          deleteTask(task);
        },
      );
    }
  }
}
