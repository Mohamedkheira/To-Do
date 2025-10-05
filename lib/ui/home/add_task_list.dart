import 'package:flutter/material.dart';
import 'package:todo/core/components/date_time_fild.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/components/material_text_filed.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/font_wights.dart';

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
      padding: EdgeInsetsDirectional.only(start: 18, end: 18, top: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(12),
          topEnd: Radius.circular(12),
        ),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            Text('Add New Task', style: Theme.of(context).textTheme.labelLarge,textAlign: TextAlign.center,),
            MaterialTextFiled(label: 'enter your task Title',
            controller: title,
              validation: (text) {
              if(text ==null || text.trim().isEmpty){
                return 'please Enter The Task';
              }
                return null;
              },
            ),
            MaterialTextFiled(label: 'enter your task Details', lines: 3,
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
                    title: 'Task Date',
                    hint:  selectedDate == null
                        ? '${DateTime.now().day} / ${DateTime.now().month} / ${DateTime.now().year}'
                        : '${selectedDate?.day} / ${selectedDate?.month} / ${selectedDate?.year}',
                    onClick: (){
                      showDatePickerDialog();
                    },
                  ),
                ),
                Expanded(
                  child: DateTimeFiled(

                    title: 'Task Time',
                         hint: selectedTime==null
                        ? '${TimeOfDay.now().hour} : ${TimeOfDay.now().minute}'
                        : '${selectedTime?.hour} : ${selectedTime?.minute}',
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
              'Add',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeights.bold,
                color: AppColors.whiteColor
              ),
            ),
            ),
          ],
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

  void addTask() {
    if(formKey.currentState?.validate()==false){
      return;
    }
    if(selectedTime==null) {
      showMassageDialog(context, massage: 'Please Enter The Time',posActionTitle: 'OK');
      return;
    }
    if(selectedDate==null) {
      showMassageDialog(context, massage: 'Please Enter The Date',posActionTitle: 'OK');
      return;
    }

  }
}
