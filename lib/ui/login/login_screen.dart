import 'package:flutter/material.dart';
import 'package:todo/core/components/app_text_filed.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/font_wights.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/core/resourses/validation_utils.dart';
import 'package:todo/ui/home/home_screen.dart';

import '../../core/resourses/assets_image.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainRoute,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 46),
            Image.asset(AssetsImage.logoRoute, width: double.infinity),
           Expanded(
             child: SingleChildScrollView(
               child: Center(
                 child: Form(
                   key: formKey,
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.stretch,
                     children: [
                       AppTextFiled(
                         title: 'Email',
                         hint: 'Enter Your Email',
                         controller: email,
                         validation: (text) {
                           if(text?.isEmpty ==true){
                             return 'Your Email Is Not Found';
                           }if(emailValidation(text??"Not Found")){
                             return 'Enter Valid Email';
                           }
                           return null;
                         },
                       ),
                       SizedBox(
                         height: 18,
                       ),
                       AppTextFiled(
                         title: 'Password',
                         hint: 'Enter Your Password',
                         controller: password,
                         validation: (text) {
                           if(text?.isEmpty ==true){
                             return 'Your Password Is Not Found';
                           }
                           if(passwordValidation(text??"Not Found")){
                             return 'Enter Valid Password';
                           }
                           return null;
                         },
                       ),

                       TextButton(
                         onPressed: () {
                         },
                         style: ButtonStyle(
                           alignment: AlignmentDirectional.centerEnd
                         ),
                         child: Text('Forget Password',
                             style: Theme.of(context).textTheme.titleMedium?.copyWith(
                               fontWeight: FontWeights.regular,
                             )
                         ),
                       ),
                       SizedBox(
                         height: 20,
                       ),
                       ElevatedButton(
                         style: ElevatedButton.styleFrom(
                           backgroundColor: AppColors.whiteColor,
                           padding: EdgeInsets.symmetric(vertical: 18),
                           shape: RoundedRectangleBorder(
                             borderRadius: BorderRadiusGeometry.circular(12),
                           ),
                         ),
                         onPressed: () {
                           login();
                         },
                         child: Text(
                           'Login',
                           style: Theme.of(context).textTheme.titleMedium
                               ?.copyWith(color: AppColors.mainRoute),
                         ),
                       ),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text('Don’t have an account?',
                               style: Theme.of(context).textTheme.titleMedium
                           ),
                           TextButton(
                             onPressed: () {
                               Navigator.pushNamed(context, RouteManager.registerRoute);
                             },
                             child: Text('Create Account',
                                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                     decoration: TextDecoration.underline
                                 ),
                             ),
                           ),
                         ],
                       ),
                     ],
                   ),
                 ),
               ),
             ),
           )
          ],
        ),
      ),
    );
  }

  void login() {
    formKey.currentState!.validate();

  }


}
