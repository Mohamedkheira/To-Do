import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/auth/firebase_auth_code.dart';
import 'package:todo/core/components/app_text_filed.dart';
import 'package:todo/core/components/dialog_utiles.dart';
import 'package:todo/core/providers/auth_provider.dart';
import 'package:todo/core/resourses/app_colors.dart';
import 'package:todo/core/resourses/assets_image.dart';
import 'package:todo/core/resourses/route_manager.dart';
import 'package:todo/core/resourses/validation_utils.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController fullName = TextEditingController();

  final TextEditingController email = TextEditingController();

  final TextEditingController password = TextEditingController();

  final TextEditingController passwordConfirmation = TextEditingController();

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
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 18),
                      AppTextFiled(
                        title: 'Full Name',
                        hint: 'Please enter Your Name',
                        controller: fullName,
                        validation: (text) {
                          if (text?.trim().isEmpty == true) {
                            return 'Please Check your Name';
                          }
                          if ((text?.length ?? 0) > 8) {
                            return 'full Name at least 8 chars';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 18),
                      AppTextFiled(
                        title: 'Email',
                        hint: 'Please enter Email',
                        controller: email,
                        keyboard: TextInputType.emailAddress,
                        validation: (text) {
                          if (text?.trim().isEmpty == true) {
                            return 'Please Check your email';
                          }
                          if (emailValidation(text?.trim() ?? "not fined")) {
                            return 'Enter valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 18),
                      AppTextFiled(
                        title: 'Password',
                        hint: 'Please enter password',
                        controller: password,
                        keyboard: TextInputType.text,
                        securePassword: true,
                        validation: (text) {
                          if (text?.trim().isEmpty == true) {
                            return 'Please Check your Password';
                          }
                          if (passwordValidation(text ?? "not fined")) {
                            return 'Your password is least 8 chars';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 18),
                      AppTextFiled(
                        title: 'Password Conformation',
                        hint: 'Please enter password conformation',
                        keyboard: TextInputType.text,
                        securePassword: true,
                        controller: passwordConfirmation,
                        validation: (text) {
                          if (text?.trim().isEmpty == true) {
                            return 'Please Check your Password';
                          }
                          if (password.text != text) {
                            return "the password doesn't match";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 18),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.whiteColor,
                          padding: EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                        ),
                        onPressed: () {
                          register();
                        },
                        child: Text(
                          'Sign up',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(color: AppColors.mainRoute),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already Have Account?',
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                RouteManager.loginRoute,
                              );
                            },
                            child: Text(
                              'Log In',
                              style: Theme.of(context).textTheme.displayMedium
                                  ?.copyWith(
                                    decoration: TextDecoration.underline,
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
          ],
        ),
      ),
    );
  }

  void register() {
    if (formKey.currentState?.validate == false) {
      return;
    }
      createAccount();

  }


  void createAccount() async {
    var authProvider = Provider.of<AppAuthProvider>(context,listen: false);
    try {
      showLoadingDialog(context,massage: 'Please Wait...');
      final addUser = await authProvider.createUserWithEmailAndPassword(
          email.text,
          password.text,
        fullName.text,
      );
      hideLoading(context);
      if(addUser==null){
        showMassageDialog(
          context,
          massage: 'Something want wrong',
          posActionButton: () {
            createAccount();
          },
          posActionTitle: 'try again',
        );
        return;
      }
        showMassageDialog(
          context,
          massage: 'Welcome User Create Successfully',
          posActionButton: () {
            Navigator.pushReplacementNamed(context, RouteManager.homeRoute);
          },
          posActionTitle: 'ok',
        );

    } on FirebaseAuthException catch (e) {
      String massage = 'Some Think Wrong ';
      if (e.code == FireBaseAuthCode.weakPassword) {
        massage = 'The password provided is too weak.';
      } else if (e.code == FireBaseAuthCode.emailIsUsed) {
        massage ='The account already exists for that email.';
      }
      hideLoading(context);
      showMassageDialog(
        context,
        massage: massage,
        posActionTitle: 'try again',
      );

    } catch (e) {
      String massage = 'Some Think Wrong ';
      hideLoading(context);
      showMassageDialog(
        context,
        massage: massage,
        posActionButton: () {
         register();
        },
        posActionTitle: 'try again',
      );
    }
  }
}
