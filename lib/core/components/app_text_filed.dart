import 'package:flutter/material.dart';
import 'package:todo/core/resourses/app_colors.dart';

import '../resourses/font_wights.dart';

typedef Validation = String? Function(String? text);
class AppTextFiled extends StatefulWidget {
  final String title;
  final String hint;
  final TextInputType keyboard;
  final bool securePassword;
  final Validation? validation;
  final TextEditingController? controller;

  const AppTextFiled({
    super.key,
    required this.title,
    required this.hint,
    this.keyboard = TextInputType.text,
    this.securePassword = false,
    this.validation,
    this.controller,
  });

  @override
  State<AppTextFiled> createState() => _AppTextFiledState();
}

class _AppTextFiledState extends State<AppTextFiled> {
  bool isVisible = true;

  @override
  void initState() {
    super.initState();
    isVisible = widget.securePassword;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeights.medium),
        ),
        SizedBox(height: 12),
        TextFormField(
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            hintText: widget.hint,
            errorStyle: TextStyle(
              color: Colors.red,
            ),

            suffixIcon: widget.securePassword
                ? InkWell(
                    onTap: () {
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                    child: isVisible
                        ? Icon(
                            Icons.visibility_outlined,
                            color: AppColors.blueColor,
                          )
                        : Icon(
                            Icons.visibility_off_outlined,
                            color: AppColors.blueColor,
                          ),
                  )
                : null,
            helperStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.blackColor,
              fontWeight: FontWeights.light,
            ),
            filled: true,
            fillColor: AppColors.whiteColor,
          ),
          keyboardType: widget.keyboard,
          obscureText: isVisible,
          controller: widget.controller,
          validator: widget.validation,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.blackColor,
            fontWeight: FontWeights.regular,
          ),
        ),
      ],
    );
  }
}
