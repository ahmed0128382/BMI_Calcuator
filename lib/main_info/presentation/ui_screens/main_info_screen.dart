import 'package:bmi/colors.dart';
import 'package:bmi/main_info/presentation/components/cutsom_text_form_with_lable.dart';
import 'package:bmi/onboarding/presentaion/components/custom_button.dart';
import 'package:bmi/result_screen/presentation/ui_screens/reslut_screen.dart';
import 'package:flutter/material.dart';

class MainInfoScreen extends StatefulWidget {
  const MainInfoScreen({super.key});

  @override
  State<MainInfoScreen> createState() => _MainInfoScreenState();
}

class _MainInfoScreenState extends State<MainInfoScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  bool flage = true; // true = male, false = female
  final GlobalKey<FormState> key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BMI',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 40,
            color: AppColors.green,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Form(
            key: key,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextFormWithLable(
                  label: 'Name',
                  controller: nameController,
                  validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Name can\'t be empty';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                CustomTextFormWithLable(
                  label: 'Birth Date',
                  controller: birthDateController,
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime(2000),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        birthDateController.text =
                            "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                      });
                    }
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select birth date";
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CustomChoice(
                      imagePath: 'assets/images/male.png',
                      title: 'male',
                      isSelected: flage,
                      onTap: () {
                        setState(() => flage = true);
                      },
                    ),
                    CustomChoice(
                      imagePath: 'assets/images/female.png',
                      title: 'female',
                      isSelected: !flage,
                      onTap: () {
                        setState(() => flage = false);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                CustomTextFormWithLable(
                  label: 'Your Height(cm)',
                  controller: heightController,
                  showIncreaseAndDecreaseValue: true,
                  textInputType: TextInputType.number,
                  isInputDigits: true,
                  validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Height can\'t be empty';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                CustomTextFormWithLable(
                  label: 'Your Weight(kg)',
                  controller: weightController,
                  showIncreaseAndDecreaseValue: true,
                  textInputType: TextInputType.number,
                  isInputDigits: true,
                  validator: (p0) {
                    if (p0 == null || p0.isEmpty) {
                      return 'Weight can\'t be empty';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 100), // space for the bottom button
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20),
        child: CustomButton(
          title: 'Calculate BMI',
          onTap: () {
            if (key.currentState!.validate()) {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => ResultScreen(
                  name: nameController.text,
                  kHeight: heightController.text,
                  weight: weightController.text,
                  birthDate: birthDateController.text, // 👈 add this
                  gender: flage ? "male" : "female",
                ),
              ));
            }
          },
        ),
      ),
      resizeToAvoidBottomInset: false,
    );
  }
}

class CustomChoice extends StatelessWidget {
  const CustomChoice({
    super.key,
    required this.imagePath,
    required this.title,
    this.onTap,
    required this.isSelected,
  });

  final String imagePath, title;
  final Function()? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppColors.deepBurble : Colors.transparent,
        ),
      ),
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
