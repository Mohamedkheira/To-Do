import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/assets_image.dart';

class TasksListItem extends StatelessWidget {
  const TasksListItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Slidable(

      startActionPane: ActionPane(
        extentRatio: 0.3,
          motion: BehindMotion(),
          children: [
            SlidableAction(onPressed: (value){},
              icon: Icons.delete,
              label: 'Delete',
              backgroundColor: AppColors.deleteColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
            ),
          ]),
      child: Container(
        margin: EdgeInsetsDirectional.only(
          top: 40,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.inversePrimary,
              borderRadius: BorderRadius.circular(15),

        ),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Row(
          children: [
            Container(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
              height: 62,
              width: 4,
            ),
            SizedBox(width: 26),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Task title',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.watch_later_outlined,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Text(
                        'time',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ElevatedButton(onPressed: () {}, child: Icon(Icons.check)),
          ],
        ),
      ),
    );
  }
}
