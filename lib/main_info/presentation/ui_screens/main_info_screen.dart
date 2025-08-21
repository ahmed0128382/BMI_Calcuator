import 'package:bmi/colors.dart';
import 'package:bmi/main_info/presentation/components/cutsom_text_form_with_lable.dart';
import 'package:bmi/onboarding/presentaion/components/custom_button.dart';
import 'package:flutter/material.dart';

class MainInfoScreen extends StatefulWidget {
  MainInfoScreen({super.key});

  @override
  State<MainInfoScreen> createState() => _MainInfoScreenState();
}

class _MainInfoScreenState extends State<MainInfoScreen> {
  TextEditingController nameController = TextEditingController();

  TextEditingController birthDateController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  bool flage = true;
  GlobalKey <FormState> key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery
        .of(context)
        .size
        .height;
    final width = MediaQuery
        .of(context)
        .size
        .width;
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
        child: Form(
          key:key,
          child: Column(
            children: [
              CustomTextFormWithLable(
                label: 'Name',
                controller: nameController,
                validator: (p0) {
                  if (p0 == null || p0.isEmpty) {
                    return 'name can\'t be empty';
                  }
                  return null;
                },
              ),
              SizedBox(
                height: height * 0.01,
              ),
              CustomTextFormWithLable(
                  label: 'BirthDate', controller: birthDateController),
              SizedBox(
                height: height * 0.01,
              ),
              Row(
                children: [
                  Text(
                    'Choose Gender',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.01,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomChooice(
                    imagePath: 'assets/images/male.png',
                    title: 'male',
                    isSelected: flage == true,
                    onTap: () {
                      flage = true;
                      setState(() {});
                    },
                  ),
                  CustomChooice(
                    imagePath: 'assets/images/female.png',
                    title: 'male',
                    isSelected: flage == false,
                    onTap: () {
                      flage = false;
                      setState(() {});
                    },
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.02,
              ),
              CustomTextFormWithLable(
                label: 'Your Height(cm)',
                controller: heightController,
                showIncreaseAndDecreaseValue: true,
                textInputType: TextInputType.number,
                isInputDigits: true,

              ),
              SizedBox(
                height: height * 0.01,
              ),
              CustomTextFormWithLable(
                label: 'Your Weight(kg)',
                controller: weightController,
                showIncreaseAndDecreaseValue: true,
                textInputType: TextInputType.number,
                isInputDigits: true,
              ),
              Spacer(),
              CustomButton(
                title: 'Calculate BMI',
                onTap: () {
                  // trigger validator
                  if(key.currentState!.validate()){
                    print(nameController.text);
                  }

                },
              ),
              SizedBox(
                height: height * 0.03,
              )
            ],
          ),
        ),
      ),
    );
  }
}


class CustomChooice extends StatelessWidget {
  const CustomChooice({super.key,
    required this.imagePath,
    required this.title,
    this.onTap,
    required this.isSelected});

  final String imagePath, title;
  final Function()? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            // width: isSelected ? 2:1,
              color: isSelected ? AppColors.deepBurble : Colors.transparent)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(imagePath),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
