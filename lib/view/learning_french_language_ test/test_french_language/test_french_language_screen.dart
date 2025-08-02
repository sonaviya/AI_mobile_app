import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/test_detail_screen.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';

class TestFrenchLanguageScreen extends ConsumerStatefulWidget {
  const TestFrenchLanguageScreen({super.key});

  static String route = "TestFrenchLanguageScreen";

  @override
  ConsumerState<TestFrenchLanguageScreen> createState() =>
      _TestFrenchLanguageScreenState();
}

class _TestFrenchLanguageScreenState
    extends ConsumerState<TestFrenchLanguageScreen> {
  final List<Map<String, dynamic>> testLevels = [
    {
      "title": "Listening comprehension",
      "completedLevels": 4,
      "totalLevels": 4,
      "description":
          "Listening comprehension assesses a learner's ability to understand spoken language in the target language. This could include dialogues, monologues, interviews, etc."
    },
    {
      "title": "Written comprehension",
      "completedLevels": 4,
      "totalLevels": 4,
      "description":
          "Reading comprehension assesses the ability to read and understand written texts in the target language, whether articles, emails, stories, or instructions."
    },
    {
      "title": "Oral expression",
      "completedLevels": 4,
      "totalLevels": 4,
      "description":
          "Speaking assesses a learner's ability to express themselves clearly and effectively in the target language in various situations (conversations, presentations, etc.)."
    },
    {
      "title": "Written expression",
      "completedLevels": 4,
      "totalLevels": 4,
      "description":
          "Writing assesses the ability to write coherent and appropriate texts in the target language, such as emails, essays, letters, or other forms of written communication."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                color: AppColors.lightWhite,
                height: 60.h,
                child: const AppBarWithArrowIconNew(
                  title: "Test French Language",
                ),
              ),
              Expanded(
                  child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  final level = testLevels[index];
                  return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TestDetailScreen(
                                    testTitle: level['title'],
                                    description: level['description'],
                                  )),
                        );
                      },
                      child: Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: 15.w, vertical: 8.h),
                          height: 150.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF132866),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 20.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      level['title'],
                                      style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white),
                                    ),
                                    Text(
                                      "${level['totalLevels']} test level",
                                      style: TextStyle(
                                        color: const Color(0xffACB5BB),
                                        fontSize: 14.0.sp,
                                      ),
                                    ),
                                    Row(
                                      children: List.generate(
                                        level['totalLevels'],
                                            (i) => Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Container(
                                            height: 40.h,
                                            width: 40.w,
                                            decoration: BoxDecoration(
                                              image: i < level['completedLevels']
                                                  ? DecorationImage(
                                                fit: BoxFit.fill,
                                                image: AssetImage(
                                                  (index == 0 && i == 0)
                                                      ? Images.rightYellowBg
                                                      : [Images.oneBorder, Images.twoBorder, Images.threeBorder, Images.fourBorder][i],
                                                ),
                                              )
                                                  : null,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),






                                  ],
                                ),
                              ),
                              Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Image.asset(
                                    Images.bg1Img,
                                    height: 30.h,
                                    width: 70.w,
                                    fit: BoxFit.fill,
                                  ))
                            ],
                          )));
                },
              ))
            ],
          ),
        ));
  }
}
