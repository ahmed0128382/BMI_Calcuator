import 'package:bmi/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormWithLable extends StatelessWidget {
  const CustomTextFormWithLable({
    super.key,
    required this.label,
    required this.controller,
    this.increaseValue,
    this.decreaseValue,
    this.showIncreaseAndDecreaseValue = false,
    this.textInputType,
    this.isInputDigits = false,
    this.validator,
    this.onTap,
  });

  final String label;
  final TextEditingController controller;
  final Function()? increaseValue;
  final Function()? decreaseValue;
  final bool? showIncreaseAndDecreaseValue;
  final bool? isInputDigits;
  final TextInputType? textInputType;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: AppColors.black,
            fontSize: 16,
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        TextFormField(
          controller: controller,
          validator: validator,
          onTap: onTap,
          readOnly: onTap != null, // prevent manual typing when using picker
          keyboardType: textInputType,
          inputFormatters:
              isInputDigits! ? [FilteringTextInputFormatter.digitsOnly] : null,
          textAlign: showIncreaseAndDecreaseValue!
              ? TextAlign.center
              : TextAlign.start,
          decoration: InputDecoration(
            suffixIcon: showIncreaseAndDecreaseValue!
                ? InkWell(onTap: increaseValue, child: const Icon(Icons.add))
                : null,
            prefixIcon: showIncreaseAndDecreaseValue!
                ? InkWell(onTap: decreaseValue, child: const Icon(Icons.remove))
                : null,
            fillColor: AppColors.burble2,
            filled: true,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
