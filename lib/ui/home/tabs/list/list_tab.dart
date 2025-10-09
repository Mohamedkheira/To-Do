import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/data_base/collcetions/task_collcetion.dart';
import 'package:todo/core/data_base/model/add_task.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/providers/task_provider.dart';
import 'package:todo/core/resourses/font_wights.dart';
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

  @override
  void initState() {
    super.initState();
    authProvider = Provider.of<AppAuthProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    taskProvider = TaskProvider.getInstance(context);
    return FutureBuilder<List<Task>>(
      future: taskProvider.getAllTasks(authProvider.authUser?.uid ?? ''),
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
        var tasksList = snapshot.data;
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
