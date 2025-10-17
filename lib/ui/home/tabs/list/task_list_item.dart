import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/data_base/model/add_task.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/providers/task_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/core/theme/locale_utils.dart';
import 'package:todo/ui/app_data_utils.dart';

typedef DeleteClick = void Function(Task task);

class TasksListItem extends StatefulWidget {
  final DeleteClick deleteClick;
  final Task task;

  const TasksListItem({
    super.key,
    required this.task,
    required this.deleteClick,
  });

  @override
  State<TasksListItem> createState() => _TasksListItemState();
}

class _TasksListItemState extends State<TasksListItem> {
  late AppAuthProvider authProvider;
  late TaskProvider taskProvider;


  @override
  Widget build(BuildContext context) {
     authProvider = Provider.of<AppAuthProvider>(context, listen: false);
    taskProvider = TaskProvider.getInstance(context);

    return Padding(
      padding: const EdgeInsets.only(top: 46),
      child: Slidable(
        startActionPane: ActionPane(
          extentRatio: 0.3,
          motion: BehindMotion(),
          children: [
            SlidableAction(
              onPressed: (buildContext) {
                showMassageDialog(
                  context,
                  massage: "Are You Sure You Want Delete The Task",
                  posActionTitle: 'confirm',
                  posActionButton: () {
                    widget.deleteClick(widget.task);
                  },
                  negActionTitle: 'cansel',
                );
              },
              icon: Icons.delete,
              label: 'Delete',
              backgroundColor: AppColors.deleteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
            ),
          ],
        ),
        child: InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              RouteManager.editeRoute,
              arguments: widget.task,
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.inversePrimary,
              borderRadius: BorderRadius.circular(15),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Row(
              children: [
                Container(
                  color: widget.task.isDone == true
                      ? AppColors.greenColor
                      : Theme.of(context).colorScheme.onPrimaryContainer,
                  height: 62,
                  width: 4,
                ),
                SizedBox(width: 26),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${widget.task.title}',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: widget.task.isDone == true
                              ? AppColors.greenColor
                              : null,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.watch_later_outlined,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                          SizedBox(width: 4),
                          Text(
                            TimeOfDay.fromDateTime(DateTime.fromMillisecondsSinceEpoch(widget.task.time??0)).timeOnly().formatTime(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.task.isDone == true
                        ? Colors.transparent
                        : null,
                    elevation: widget.task.isDone == true ? 0 : null,
                  ),
                  onPressed: () {
                   Task newTask  = Task(
                      id: widget.task.id,
                      title: widget.task.title,
                      description: widget.task.description,
                      isDone: !(widget.task.isDone = false),
                    );
                    updateTask(newTask);
                    setState(() {

                    });
                  },
                  child: widget.task.isDone == true
                      ? Text(
                          appLocalizations(context).done,
                          style: Theme.of(context).textTheme.displayLarge,
                        )
                      : Icon(Icons.check),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void updateTask(Task task) {
    showLoadingDialog(context, massage: "Please Wait......");
    try {
      taskProvider.updateTask(authProvider.authUser!.uid, task);
      hideLoading(context);
      setState(() {});
    } catch (e) {
      showMassageDialog(
        context,
        massage: 'something wrong',
        posActionTitle: 'try again',
        posActionButton: () {
          updateTask(task);
        },
      );
    }
  }
}
