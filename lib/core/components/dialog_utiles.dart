import 'package:flutter/material.dart';
import 'package:todo/core/resourses/app_colors.dart';

void showMassageDialog(
    BuildContext context,
{
  required String massage,
  String? posActionTitle,
  VoidCallback? posActionButton,
  String? negActionTitle,
  VoidCallback? negActionButton,
  bool isCansel = true
}

    ){
  List<Widget> action= [];

  if(posActionTitle!=null){
    action.add(
      TextButton(onPressed:
          (){
        Navigator.pop(context);
        posActionButton?.call();
      },
          child: Text(posActionTitle,style: Theme.of(context).textTheme.displaySmall,)),
    );
  }
  if(negActionTitle!=null){
    action.add(
      TextButton(onPressed:
          (){
        Navigator.pop(context);
        negActionButton?.call();
      },
          child: Text(negActionTitle,style: Theme.of(context).textTheme.displaySmall?.copyWith(
            color: AppColors.wrongColor,
          ),)),
    );
  }

  showDialog(context: context,
      barrierDismissible: isCansel,
      builder: (context) {
        return AlertDialog(
          content: Text(massage,style: Theme.of(context).textTheme.labelMedium,),
          actions: action,
        );
      },);
}
void showLoadingDialog(BuildContext context ,{required String massage , bool isCansel = true}){

  showDialog(context: context,
      barrierDismissible: isCansel,
    builder: (context) {
    return AlertDialog(

      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CircularProgressIndicator(
            color: AppColors.blueColor,
          ),
          Text(massage,style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  },);
}


void hideLoading(BuildContext context){
  Navigator.pop(context);
}