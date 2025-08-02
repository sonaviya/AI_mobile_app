import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class AssesingPersonConditionWidget extends StatelessWidget {
  const AssesingPersonConditionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            16.hb,
            Align(
              alignment: Alignment.topLeft,
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 20.r,
                ),
              ),
            ),
            8.hb,
            CircleAvatar(
              backgroundColor: const Color(0xFFF96464).withOpacity(0.1),
              radius: 60.r,
              child: Image.asset(
                Images.personCondition1Png,
                height: 40.r,
                width: 40.r,
              ),
            ),
            8.hb,
            Text(
              'Assessing a Person\'s Condition',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColorTemp,
              ),
            ),
            16.hb,
            Container(
              padding: EdgeInsets.all(15.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.healthResourcesTextBg,
              ),
              child: Text(
                "SAMPLE is a mnemonic used to assess a person's condition in an emergency. It helps ensure all important factors are considered.",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryColorTemp.withOpacity(0.6),
                ),
                textAlign: TextAlign.start,
              ),
            ),
            24.hb,
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buidCard(
                      title: 'S: Signs and Symptoms',
                      description:
                          'Observe the person for any physical signs or symptoms, such as changes in skin color, breathing, or consciousness. Ask about any pain, discomfort, or unusual sensations.',
                    ),
                    _buidCard(
                      title: 'A: Allergies',
                      description:
                          'Determine if the person has any known allergies to medications, food, or environmental factors. This information can help prevent adverse reactions.',
                    ),
                    _buidCard(
                      title: 'M: Medications',
                      description:
                          'Ask the person if they are taking any prescription or over-the-counter medications. Note the names, dosages, and frequency of use.',
                    ),
                    _buidCard(
                      title: 'P: Past Medical History',
                      description:
                          'Inquire about any pre-existing medical conditions, such as heart disease, diabetes, or respiratory problems. This information can help identify potential underlying causes of the emergency.',
                    ),
                    _buidCard(
                      title: 'L: Last Meal',
                      description:
                          'Ask when the person last ate. Knowing their last meal can be helpful in assessing the cause of symptoms like nausea or abdominal pain.',
                    ),
                    _buidCard(
                      title: 'E: Events Preceding the Emergency',
                      description:
                          'Try to understand what happened before the person became ill or injured. This information can provide clues about the possible cause of the emergency.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buidCard({
    required String title,
    required String description,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.all(8.r),
        // decoration: BoxDecoration(
        //   border: Border.all(
        //     color: AppColors.black.withOpacity(0.1),
        //   ),
        //   borderRadius: BorderRadius.circular(12.r),
        // ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFF090C22).withOpacity(0.05),
              radius: 26.r,
              child: Text(
                title.substring(0, 1).toUpperCase(),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF474747),
                ),
              ),
            ),
            16.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    width: 260.w,
                    child: Text(
                      description,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColorTemp.withOpacity(0.6),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
