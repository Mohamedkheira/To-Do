import 'package:flutter/material.dart';
import 'package:todo/ui/home/tabs/list/task_list_item.dart';

class ListTab extends StatelessWidget {
  const ListTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 34),
      child: ListView.builder(
          itemBuilder: (context, index) => TasksListItem(),
          itemCount: 10),
    );
  }
}
