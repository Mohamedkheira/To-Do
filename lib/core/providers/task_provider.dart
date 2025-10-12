import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/data_base/collcetions/task_collcetion.dart';
import 'package:todo/core/data_base/model/add_task.dart';
import 'package:todo/ui/app_data_utils.dart';

class TaskProvider extends ChangeNotifier {

  var taskCollection = TaskCollection();


  Future<List<Task>> getAllTasks(String userId,DateTime selectedDate) async {
   var taskList = await taskCollection.getAllTasks(userId,selectedDate.dateOnly(),);
    return taskList ;

  }

  Future<void> removeTask(String userId,Task task) async{

     await taskCollection.removeTask(userId, task);
     notifyListeners();
    return;
  }

  Future<void> addTask(String userId,Task task) async {
    await taskCollection.createTask(userId, task);
    notifyListeners();
    return;
  }


  Future<void> updateTask(String userId,Task task)async{
    var tasks = await taskCollection.updateTask(userId, task);
    notifyListeners();
    return tasks;
  }



 static TaskProvider getInstance(BuildContext context,{bool listen = true}){
   return Provider.of<TaskProvider>(context,listen: listen);
 }
}