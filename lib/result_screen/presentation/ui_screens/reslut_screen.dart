import 'package:bmi/colors.dart';
import 'package:bmi/onboarding/presentaion/components/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                // height: height * 0.41,
                width: width,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.burble),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          'Samy Call',
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 22,
                              color: AppColors.white),
                        ),
                        Text(
                          'A 23 years old male.',
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                              color: AppColors.white),
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                         Column(
                          children: [
                            Text(
                              '16.6',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 22,
                                  color: AppColors.white),
                            ),
                            Text(
                              'BMI Calc.',
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  color: AppColors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  '16.6',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 22,
                                      color: AppColors.white),
                                ),
                                Text(
                                  'BMI Calc.',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: AppColors.white),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: height * 0.05,
                              child: VerticalDivider(
                                color: AppColors.white,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  '16.6',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 22,
                                      color: AppColors.white),
                                ),
                                Text(
                                  'BMI Calc.',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: AppColors.white),
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                    SvgPicture.asset(
                      'assets/images/Vector.svg',
                      fit: BoxFit.fitHeight,
                    )
                  ],
                ),
              ),
              SizedBox(
                height: height * 0.02,
              ),
              Container(
                padding: EdgeInsets.all(26),
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.green,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'Under Weight',
                      style: TextStyle(
                        color: AppColors.white,
                          fontSize: 22, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: height*0.01,),
                    Text(
                      'Your BMI is less than 18.5',
                      style: TextStyle(
                          color: AppColors.white,

                          fontSize: 15, fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: height*0.01,),

                    Text(
                      'Lorem ipsum dolor sit amet consectetur. Sagittis interdum dui enim imperdiet sapien cursus velit pharetra. Viverra justo tempor dictum odio. Nisl non dui integer orci nulla eget laoreet tellus. Orci nunc a orci convallis ac orci. Urna auctor at elementum sit ante maecenas ullamcorper rhoncus dictum. Morbi venenatis lectus ultrices euismod. Laoreet purus risus amet enim sagittis ut. Consectetur libero orci urnager dignissi est.',
                      style: TextStyle(
                          color: AppColors.white,

                          fontSize: 15, fontWeight: FontWeight.w500),
                    ),

                  ],
                ),
              ),
              SizedBox(
                height: height * 0.02,
              ),

              CustomButton(title: 'Calculate BMI Again',onTap: () {
                Navigator.of(context).pop();
              },)
            ],
          ),
        ),
      ),
    );
  }
}
