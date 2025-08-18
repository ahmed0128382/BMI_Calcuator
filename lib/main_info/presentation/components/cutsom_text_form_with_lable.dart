import 'package:bmi/colors.dart';
import 'package:flutter/material.dart';

class CustomTextFormWithLable extends StatelessWidget {
  const CustomTextFormWithLable({super.key, required this.label, required this.controller});

  final String label;
  final TextEditingController controller ;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
            style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
                fontSize: 16
            ),),
          SizedBox(height: MediaQuery
              .of(context)
              .size
              .height * 0.02,),
          TextFormField(
            controller:controller,
            decoration: InputDecoration(
                fillColor: AppColors.burble2,
                filled: true,
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10)
                ),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10)
                )

            ),
          ),
        ],
      ),
    );
  }
}
