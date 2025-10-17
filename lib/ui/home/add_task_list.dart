import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/components/date_time_fild.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/components/material_text_filed.dart';
import 'package:todo/core/data_base/collcetions/task_collcetion.dart';
import 'package:todo/core/data_base/model/add_task.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/providers/task_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/font_wights.dart';
import 'package:todo/core/theme/locale_utils.dart';
import 'package:todo/ui/app_data_utils.dart';

class AddTaskList extends StatefulWidget {
  const AddTaskList({super.key});

  @override
  State<AddTaskList> createState() => _AddTaskListState();
}

class _AddTaskListState extends State<AddTaskList> {

  TextEditingController title = TextEditingController();
  TextEditingController description = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.only(start: 18, end: 18, top: 20,bottom: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSecondary,
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(20),
          topEnd: Radius.circular(20),
        ),
      ),
      child: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.only(bottom:  MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 20,
              children: [
                Text(appLocalizations(context).addTask, style: Theme.of(context).textTheme.labelLarge,textAlign: TextAlign.center,),
                MaterialTextFiled(label: appLocalizations(context).titleTask,
                controller: title,
                  validation: (text) {
                  if(text ==null || text.trim().isEmpty){
                    return 'please Enter The Task';
                  }
                    return null;
                  },
                ),
                MaterialTextFiled(label: appLocalizations(context).descriptionTask, lines: 3,
                  controller: description,
                  validation: (text) {
                    if(text ==null || text.trim().isEmpty){
                      return 'please Enter The Task';
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    Expanded(
                      child: DateTimeFiled(
                        title: appLocalizations(context).taskDate,
                        hint:  selectedDate == null
                            ? DateTime.now().dateOnly().formatDate()
                            : '${selectedDate?.formatDate()}',
                        onClick: (){
                          showDatePickerDialog();
                        },
                      ),
                    ),
                    Expanded(
                      child: DateTimeFiled(
            
                        title: appLocalizations(context).taskTime,
                             hint: selectedTime==null
                            ? TimeOfDay.now().timeOnly().formatTime()
                            : '${selectedTime?.formatTime()}',
                        onClick: (){
                          showTimePickerDialog();
                        },
            
                      ),
                    ),
                  ],
            
                ),
            
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  onPressed: (){
                    addTask();
                  }, child: Text(
                  appLocalizations(context).addButton,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeights.bold,
                    color: AppColors.whiteColor
                  ),
                ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showDatePickerDialog() async {
    var date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 350)),
    );
    if (date == null) return;
    setState(() {
      selectedDate = date;
    });
  }



  void showTimePickerDialog() async {
    var time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (time == null) return;
    setState(() {
      selectedTime = time;
    });
  }


  bool isValidate(){
    bool isValid = true;
    if(formKey.currentState?.validate()==false){
      isValid = false;
    }
    if(selectedTime==null) {
      showMassageDialog(context, massage: 'Please Enter The Time',posActionTitle: 'OK');
      isValid = false;
    }
    if(selectedDate==null) {
      showMassageDialog(context, massage: 'Please Enter The Date',posActionTitle: 'OK');
      isValid = false;
    }
    return isValid;

  }
  void addTask() async {
    var authProvider = Provider.of<AppAuthProvider>(context,listen: false);
    if(isValidate()==false)return;
    Task task = Task(
      title: title.text,
      description: description.text,
      date: selectedDate?.dateOnly(),
      time: selectedTime?.timeOnly(),
    );
    TaskProvider taskProvider = TaskProvider.getInstance(context,listen: false);

    try{
      showLoadingDialog(context, massage: 'Please wait.....');
    var result = await taskProvider.addTask(authProvider.addUser?.authId??'', task);
    hideLoading(context);
    showMassageDialog(context, massage: 'Task added Successfully',
    posActionTitle: 'OK',
      posActionButton: (){
      Navigator.pop(context);
      }
    );
    }catch(e){
      hideLoading(context);
      showMassageDialog(
        context,
        massage: e.toString(),
        posActionTitle: 'ok',
      );
    }



  }
}
