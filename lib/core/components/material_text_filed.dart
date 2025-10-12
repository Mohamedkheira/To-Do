import 'package:flutter/material.dart';
import 'package:todo/core/resourses/app_colors.dart';

import '../resourses/font_wights.dart';

typedef Validation = String? Function(String? text);
typedef ChangeText = String? Function(String? text);

class MaterialTextFiled extends StatefulWidget {
  final String label;
  final TextInputType keyboard;
  final bool securePassword;
  final Validation? validation;
  final TextEditingController? controller;
  final int lines;
  final VoidCallback? onClick;
  final bool editable;
  final String? initialText;
  final ChangeText? changeText;

  const MaterialTextFiled({
    super.key,
    required this.label,
    this.keyboard = TextInputType.text,
    this.securePassword = false,
    this.validation,
    this.controller,
    this.lines = 1,
    this.onClick,
    this.editable = true,
    this.initialText,
    this.changeText,
  });

  @override
  State<MaterialTextFiled> createState() => MaterialTextFiledState();
}

class MaterialTextFiledState extends State<MaterialTextFiled> {
  bool isVisible = true;

  @override
  void initState() {
    super.initState();
    isVisible = widget.securePassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(

      initialValue: widget.initialText,
      onChanged: widget.changeText,
      onTap: (){
        widget.onClick?.call();
      },
      enableInteractiveSelection: widget.editable,
      focusNode: FocusNode(),

      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelText: widget.label,
        labelStyle: Theme.of(context).textTheme.titleSmall,
        errorStyle: TextStyle(color: Colors.red),

        counterText: '',

        suffixIcon: widget.securePassword
            ? InkWell(
                onTap: () {
                  setState(() {
                    isVisible = !isVisible;
                  });
                },
                child: isVisible
                    ? Icon(Icons.visibility_outlined)
                    : Icon(Icons.visibility_off_outlined),
              )
            : null,
        helperStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.blackColor,
          fontWeight: FontWeights.light,
        ),
      ),
      keyboardType: widget.keyboard,
      obscureText: isVisible,
      controller: widget.controller,
      validator: widget.validation,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: AppColors.blackColor,
        fontWeight: FontWeights.regular,
      ),

      maxLines: widget.lines,
    );
  }
}
