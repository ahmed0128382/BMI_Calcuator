import 'package:bmi/colors.dart';
import 'package:bmi/onboarding/presentaion/components/custom_button.dart';
import 'package:bmi/result_screen/domain/entities/bmi_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.name,
    required this.kHeight,
    required this.weight,
    required this.birthDate,
    required this.gender,
  });

  final String name;
  final String kHeight;
  final String weight;
  final String birthDate; // 👈 new
  final String gender;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late Future<BmiResponse> _bmiFuture;

  @override
  void initState() {
    super.initState();
    _bmiFuture = _calculateBmi(widget.kHeight, widget.weight, unit: 'metric');
  }

  Future<BmiResponse> _calculateBmi(String height, String weight,
      {String unit = 'metric'}) async {
    try {
      Dio dio = Dio();
      var response = await dio.get(
        'https://api.apiverve.com/v1/bmicalculator?height=$height&weight=$weight&unit=$unit',
        options: Options(
          headers: {
            'X-API-Key': "d56813a4-b981-44cd-ad94-c8018514b70e",
            "Accept": "application/json"
          },
        ),
      );

      return BmiResponse.fromJson((response.data));
    } on DioException catch (e) {
      debugPrint("Dio error: $e");
      throw e;
    } catch (e) {
      debugPrint("General error: $e");
      throw e;
    }
  }

  int _calculateAge(String birthDate) {
    try {
      // assuming format dd/MM/yyyy (because you saved it like that in MainInfoScreen)
      final parts = birthDate.split("-");
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final birth = DateTime(year, month, day);
      final today = DateTime.now();

      int age = today.year - birth.year;
      if (today.month < birth.month ||
          (today.month == birth.month && today.day < birth.day)) {
        age--;
      }
      return age;
    } catch (e) {
      return 0; // fallback if parsing fails
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
      ),
      body: FutureBuilder<BmiResponse>(
        future: _bmiFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            String errorMsg = "There is an error";
            if (snapshot.error.toString().contains("429")) {
              errorMsg =
                  "You have reached the request limit. Please try again later.";
            }
            return Center(
              child: Text(
                errorMsg,
                style: const TextStyle(fontSize: 16, color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          var data = snapshot.data!.data;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.burble,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                widget.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 22,
                                  color: AppColors.white,
                                ),
                              ),
                              Text(
                                "A ${_calculateAge(widget.birthDate)} years old ${widget.gender}.",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                  color: AppColors.white,
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              Column(
                                children: [
                                  Text(
                                    data.bmi.toStringAsFixed(2),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 22,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  const Text(
                                    'Bmi Calc',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: AppColors.white,
                                    ),
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                              SizedBox(height: height * 0.01),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Text(
                                        widget.kHeight,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 22,
                                          color: AppColors.white,
                                        ),
                                      ),
                                      const Text(
                                        'Height',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: AppColors.white,
                                        ),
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
                                        widget.weight,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 22,
                                          color: AppColors.white,
                                        ),
                                      ),
                                      const Text(
                                        'Weight',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SvgPicture.asset(
                            'assets/images/Vector.svg',
                            fit: BoxFit.fitHeight,
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  Container(
                    padding: const EdgeInsets.all(26),
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.green,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          data.risk,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        Text(
                          data.summary,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        Text(
                          data.recommendation,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomButton(
                    title: 'Calculate BMI Again',
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
