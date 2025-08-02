import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../quebec_information_screen.dart';

class QuebecQuizHome extends StatelessWidget {
  const QuebecQuizHome({this.child, super.key});

  static String route = "QuebecQuizHome";

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => const QuebecInformationScreen()),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.lightWhite,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MediaQuery.of(context).padding.top.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: BackButtonWidget(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) {
                      return const QuebecInformationScreen();
                    },
                  ));
                },
              ),
            ),
            12.hb,
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Let\'s Play',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    16.hb,
                    Container(
                      padding: EdgeInsets.all(24.r),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              Images.quizBgPng,
                            ),
                            fit: BoxFit.fill,
                          ),
                          borderRadius: BorderRadius.circular(24.r)),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 200.w,
                            child: Text(
                              'Answer Quizzes and\nEarn Exclusive Badges',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 18.sp,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    20.hb,
                    if (child != null) child!,
                    16.hb,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
