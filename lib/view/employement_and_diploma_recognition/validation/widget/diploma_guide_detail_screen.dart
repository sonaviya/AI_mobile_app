import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';

import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/assets_names/images_names.dart';

class DiplomaGuideDetailScreen extends StatelessWidget {
  static const String route = "DiplomaGuideDetailScreen";

  const DiplomaGuideDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFFEFFFF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(onTap:() {
                    Navigator.pop(context);
                  },child: Icon(Icons.arrow_back_ios_new_rounded, size: 20.w)),
                  CustomText(
                    title: 'Validation Guide',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    textColor: AppColors.textLightBlackColor,
                  ),
                  Image.asset(
                    Images.menuImg,
                    height: 20.h,
                    width: 20.w,
                  ),
                ],
              ),
              20.hb,

              // Diploma Information
              Container(
                width: SizeConfig.screenWidth,
                padding: EdgeInsets.all(pageSidePadding),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F6FF),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      title: "Diploma's Field:",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      textColor: const Color(0xFF8A8A8A),
                    ),
                    6.hb,
                    CustomText(
                      title: "Engineering",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.textLightBlackColor,
                    ),

                    const Divider(
                      color: Color(0xFFEFF0F6),
                      thickness: 2,
                    ),

                    CustomText(
                      title: "Validation Organizations:",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      textColor: const Color(0xFF8A8A8A),
                    ),
                    6.hb,
                    CustomText(
                      title: "Ordre des ingénieurs du Québec (OIQ)",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.textLightBlackColor,
                    ),

                    const Divider(
                      color: Color(0xFFEFF0F6),
                      thickness: 2,
                    ),

                    CustomText(
                      title: "Visit Website:",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      textColor: const Color(0xFF8A8A8A),
                    ),
                    6.hb,
                    CustomText(
                      title: "https://www.oiq.qc.ca/",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.textLightBlackColor,
                    ),
                  ],
                ),
              ),
              20.hb,
              CustomText(
                title: "Student Life",
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                textColor: AppColors.textLightBlackColor,
              ),
              20.hb,

              // Validation Guides Section
              Expanded(
                child: ListView(
                  children: const [
                    ValidationStep(
                      stepNumber: "1",
                      title: 'Key Responsibility',
                      details: [
                        'Complete the required application forms.',
                        'Provide certified copies of your academic transcripts, diplomas, and identity documents.',
                        'Pay the necessary fees.',
                      ],
                    ),
                    ValidationStep(
                      stepNumber: "2",
                      title: 'Evaluation of Qualifications',
                      details: [
                        'The OIQ will assess your academic credentials to determine their equivalence to a Quebec engineering degree.',
                        'This may involve a review of your coursework, exams, and practical experience.',
                      ],
                    ),
                    ValidationStep(
                      stepNumber: "3",
                      title: 'Competency Assessment',
                      details: [
                        'In some cases, you may be required to undergo a competency assessment to demonstrate your knowledge and skills in engineering.',
                        'This may involve written exams, interviews, or practical exercises.',
                      ],
                    ),
                    ValidationStep(
                      stepNumber: "4",
                      title: 'Language Proficiency',
                      details: [
                        'If your native language is not French, you may need to demonstrate proficiency in French.',
                        'This may involve taking a language test or providing proof of previous French language studies.',
                      ],
                    ),
                    ValidationStep(
                      stepNumber: "5",
                      title: 'Decision',
                      details: [
                        'The OIQ will review your application and assessment results.',
                        'If your qualifications are deemed equivalent, you will receive a certificate of equivalence.',
                        'If your qualifications are not equivalent, the OIQ may provide guidance on the additional steps required to obtain recognition.',
                      ],
                    ),
                    ValidationStep(
                      stepNumber: "",
                      title: 'Important Notes',
                      details: [
                        'The validation process may take several months to complete.  ',
                        'The specific requirements and procedures may vary depending on your country of origin and the type of engineering degree you hold.',
                        "It's essential to start the validation process well in advance of your planned arrival in Quebec.",
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Widget for Validation Steps
class ValidationStep extends StatelessWidget {
  final String stepNumber;
  final String title;
  final List<String> details;

  const ValidationStep(
      {super.key,
      required this.stepNumber,
      required this.title,
      required this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 12.r,
              backgroundColor: stepNumber.isNotEmpty
                  ? const Color(0xFF001E75)
                  : const Color(0xFFFFE1E2),
              child: Center(
                child: CustomText(
                  title: stepNumber.isNotEmpty ? stepNumber : '*',
                  textColor:
                      stepNumber.isNotEmpty ? AppColors.white : AppColors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
            ),
            8.wb,
            CustomText(
              title: '$title:',
              textColor: title != 'Important Notes'
                  ? AppColors.textLightBlackColor
                  : const Color(0xFFE60105),
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
            ),
          ],
        ),
        8.hb,
        Padding(
          padding: EdgeInsets.only(left: 24.w, bottom: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: details
                .map((detail) => Padding(
                      padding: EdgeInsets.all(5.w),
                      child: CustomText(
                        title: '• $detail',
                        textColor: const Color(0xFF5F6368),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ))
                .toList(),
          ),
        ),
        16.hb,
      ],
    );
  }
}
