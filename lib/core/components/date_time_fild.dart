import 'package:flutter/material.dart';
import 'package:todo/core/components/material_text_filed.dart';
import 'package:todo/core/resourses/font_wights.dart';

class DateTimeFiled extends StatelessWidget {
  final String title;
  final String hint;
  final VoidCallback onClick;
  const DateTimeFiled({
    super.key,
    required this.title,
    required this.hint,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeights.bold
          ),
        ),
        InkWell(
          onTap: (){
            onClick.call();
          },
          child: Text(
            hint,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              decoration: TextDecoration.underline,
            ),

          ),
        ),
      ],
    );
  }
}
