import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/listening_comprehension_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/oral%20_expression_widget.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/widgets/written_comprehension_widget.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/widget/new_back_button_widget.dart';

import '../../../component_library/assets_names/images_names.dart';

class TestDetailScreen extends ConsumerStatefulWidget {
  final String? testTitle;
  final String? description;

  const TestDetailScreen({super.key, this.testTitle, this.description});

  static String route = "TestDetailScreen";

  @override
  ConsumerState<TestDetailScreen> createState() => _TestDetailScreenState();
}

class _TestDetailScreenState extends ConsumerState<TestDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.jobHoursText,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NewBackButtonWidget(),
                20.hb,
                Center(
                                  child: Text(
                widget.testTitle!,
                style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white),
                                  ),
                                ),
                10.hb,
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: AppColors.healthResourcesTextBg.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(textAlign: TextAlign.center,
                    widget.description!,
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                  child: AppFilledButton(
                    onTap: () {
                      widget.testTitle == "Listening comprehension"
                          ? Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const ListeningComprehensionScreen(
                            title: "Listening comprehension",
                          );
                        },
                      ))
                          : widget.testTitle == "Written comprehension"
                          ? Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const ListeningComprehensionScreen(
                            title: "Written comprehension",
                          );
                        },
                      ))
                          : widget.testTitle == "Oral expression"
                          ? Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const ListeningComprehensionScreen(
                            title: "Oral expression",
                          );
                        },
                      ))
                          : Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const ListeningComprehensionScreen(
                            title: "Written expression",
                          );
                        },
                      ));
                    },
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.5), // White shadow
                        blurRadius: 10,
                        offset: const Offset(-2, -2),
                      ),
                      BoxShadow(
                        color: const Color(0xFF001E75).withOpacity(0.5),
                        // Dark blue shadow
                        blurRadius: 10,
                        offset: const Offset(2, 5),
                      ),
                      BoxShadow(
                        color: Colors.white.withOpacity(0.5), // White shadow
                        blurRadius: 10,
                        offset: const Offset(2, 2),
                      ),
                    ],
                    color: AppColors.primaryColor,
                    title: "Get started now",
                    height: 53.h,
                    radius: 100.r,
                    textSize: 14.sp,
                    textColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
