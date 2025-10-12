import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/components/date_time_fild.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/components/material_text_filed.dart';
import 'package:todo/core/data_base/model/add_task.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/providers/task_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/font_wights.dart';
import 'package:todo/core/theme/locale_utils.dart';
import 'package:todo/ui/app_data_utils.dart';

class EditeScreen extends StatefulWidget {
  const EditeScreen({super.key});

  @override
  State<EditeScreen> createState() => _EditeScreenState();
}


class _EditeScreenState extends State<EditeScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController description = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  var formKey = GlobalKey<FormState>();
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

    Task task = ModalRoute.of(context)?.settings.arguments as Task;

    if(title.text.isEmpty||description.text.isEmpty||selectedDate ==null || selectedTime ==null) {
      title.text = task.title ?? '';
      description.text = task.description ?? '';
      selectedTime = TimeOfDay.fromDateTime(DateTime.fromMillisecondsSinceEpoch(task.time??0));
      selectedDate = DateTime.fromMillisecondsSinceEpoch(task.date ?? 0);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(appLocalizations(context).todoTitle),
      ),
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height*0.06,
            color: AppColors.lightPrimary,
          ),
          Card(
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            color: Theme.of(context).colorScheme.onSecondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 30,
                    children: [
                      Text(appLocalizations(context).editeTask, style: Theme.of(context).textTheme.labelLarge,textAlign: TextAlign.center,),
                      MaterialTextFiled(
                        label: appLocalizations(context).taskName,
                        controller: title,
                        validation: (text) {
                          if(text ==null || text.trim().isEmpty){
                            return 'please Enter The Task';
                          }
                          return null;
                        },
                      ),
                      MaterialTextFiled(
                        label: appLocalizations(context).detailsTask, lines: 3,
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

                      Container(
                        padding: EdgeInsets.only(bottom: 20),
                        child: ElevatedButton(

                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(12),
                            ),
                          ),
                          onPressed: (){
                            Task newTask = Task(
                              title: title.text,
                              description: description.text,
                              date: selectedDate?.millisecondsSinceEpoch,
                              time: selectedTime?.timeOnly(),
                              isDone: task.isDone,
                              id: task.id
                            );
                            editeTask(newTask);
                            Navigator.pop(context);
                          }, child: Text(
                          appLocalizations(context).applyButton,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeights.bold,
                              color: AppColors.whiteColor
                          ),
                        ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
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
      var _ = await taskProvider.addTask(authProvider.addUser?.authId??'', task);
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

  void editeTask(Task task) {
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
          editeTask(task);
        },
      );
    }
  }

}
