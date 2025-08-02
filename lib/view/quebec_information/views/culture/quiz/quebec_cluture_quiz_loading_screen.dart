import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz_questions_page.dart';
import '../../../../../api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';

class CultureQuizLoadingScreen extends StatefulWidget {
  CultureQuizDetailModel? cultureQuizDetail;

  CultureQuizLoadingScreen({super.key, this.cultureQuizDetail});

  @override
  CultureQuizLoadingScreenState createState() => CultureQuizLoadingScreenState();
}

class CultureQuizLoadingScreenState extends State<CultureQuizLoadingScreen> {
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  void _startLoading() {
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      setState(() {
        _progress += 0.02;
        if (_progress >= 1.0) {
          timer.cancel();
          _navigateToNextScreen();
        }
      });
    });
  }

  void _navigateToNextScreen() {
    Navigator.pushReplacementNamed(
      arguments: widget.cultureQuizDetail,
      context,
      QuebecCultureQuizQuestionsPage.route,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Images.quizLoadingImg),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "Loading...",
              style: TextStyle(
                  fontSize: 32.sp,
                  color: AppColors.white,
                  fontWeight: FontWeight.w700),
            ),
            20.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: LinearProgressIndicator(
                  value: _progress,
                  backgroundColor: Colors.white,
                  valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFFFFC107)),
                  // Yellow
                  minHeight: 12.h,
                ),
              ),
            ),
            150.hb,
          ],
        ),
      ),
    );
  }
}