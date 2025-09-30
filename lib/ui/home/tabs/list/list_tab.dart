import 'package:flutter/material.dart';
import 'package:todo/ui/home/tabs/list/task_list_item.dart';

class ListTab extends StatelessWidget {
  const ListTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 34,horizontal: 34),
      child: ListView.separated(
          itemBuilder: (context, index) => TasksListItem(),
          separatorBuilder: (_, __) => Container(height: 44,),
          itemCount: 10),
    );
  }
}
