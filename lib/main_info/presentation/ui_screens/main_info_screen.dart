import 'package:bmi/colors.dart';
import 'package:bmi/main_info/presentation/components/cutsom_text_form_with_lable.dart';
import 'package:flutter/material.dart';

class MainInfoScreen extends StatelessWidget {
  MainInfoScreen({super.key});

  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BMI',
          style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 40,
              color: AppColors.green),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            CustomTextFormWithLable(
              label: 'Name',
              controller: nameController,
            ),
            ElevatedButton(
                onPressed: () {
                  print(nameController.text);
                },
                child: Text('Test'))
          ],
        ),
      ),
    );
  }
}
