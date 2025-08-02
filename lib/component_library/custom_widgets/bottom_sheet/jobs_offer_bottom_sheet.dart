import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/bottom_sheet/apply_job_selection.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/job_offer_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/tag_widget.dart';
import 'package:ir_mobile_app/view/on_boarding/widgets/custom_button.dart';

import '../../colors/app_colors.dart';
import 'package:flutter/material.dart';

import 'apply_with_cv_bottom_sheet.dart';

class JobDetailsBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      bottomSheet: Container(
        // height: 45.sp,
        width: double.infinity,
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(8.0.w),
          child: CustomButton(
            text: "Apply Now",
            borderRadiusValue: 10,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                builder: (context) => ApplyJobSelection(),
              );
            },
            textColor: AppColors.white,
            borderColor: AppColors.textLightBlackColor1,
            backgroundColors: AppColors.textLightBlackColor1,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: DefaultTabController(
          length: 2,
          child: Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 30.sp,
                ),
                Row(
                  children: [
                    BackButtonWidget(),
                    SizedBox(
                      width: SizeConfig.screenWidth! / 4,
                    ),
                    Center(
                        child: CustomText(
                      title: 'Job Details',
                      textColor: AppColors.primaryColorTemp.withOpacity(0.8),
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ))
                  ],
                ),
                20.hb,
                const JobOfferCard(findJob: true),
                20.hb,
                Container(
                  height: 50.sp,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F2F2), // Background for the TabBar
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: TabBar(
                    labelStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                        color: AppColors.primaryColorTemp),
                    unselectedLabelStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                        color: AppColors.primaryColorTemp.withOpacity(0.6)),
                    labelColor: AppColors.textLightBlackColor,
                    dividerColor: Colors.transparent,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorPadding: EdgeInsets.all(8.w),
                    indicator: BoxDecoration(
                      color: Colors.white, // Background for selected tab
                      borderRadius:
                          BorderRadius.circular(20.r), // Circular tab style
                    ),
                    tabs: const [
                      Tab(
                        text: 'About The Job',
                      ),
                      Tab(text: 'Company Details'),
                    ],
                  ),
                ),
                10.hb,
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildAboutJobContent(),
                      _buildCompanyDetails(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAboutJobContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Change this to min
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              title: 'Job Description',
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
              textColor: AppColors.textLightBlackColor.withOpacity(0.8),
            ),
            8.hb,
            CustomText(
              title:
                  'We are seeking a skilled Agricultural Equipment Technician to join our team. The successful candidate will be responsible for maintaining, repairing, and servicing a variety of agricultural machinery.',
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
            ),
            16.hb,
            CustomText(
              title: 'Key Responsibilities',
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              textColor: AppColors.textLightBlackColor.withOpacity(0.8),
            ),
            8.hb,
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.fadedTextColor.withOpacity(0.2),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBulletPoint(
                        'Diagnose equipment malfunctions using diagnostic tools and technical manuals.'),
                    _buildBulletPoint(
                        'Repair or replace defective parts and components.'),
                    _buildBulletPoint(
                        'Perform routine maintenance, including inspections, cleaning, and lubrication.'),
                    _buildBulletPoint(
                        'Operate agricultural equipment to test repaired systems.'),
                    _buildBulletPoint(
                        'Adhere to safety protocols and regulations.'),
                  ],
                ),
              ),
            ),
            16.hb,
            Text(
              'Qualifications',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
                color: AppColors.textLightBlackColor.withOpacity(0.8),
              ),
            ),
            8.hb,
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.fadedTextColor.withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  _buildBulletPoint(
                      'Technical diploma or equivalent experience in agricultural equipment repair.'),
                  _buildBulletPoint(
                      'Strong mechanical and electrical aptitude.'),
                  _buildBulletPoint(
                      'Proficiency in using diagnostic tools and equipment.'),
                  _buildBulletPoint(
                      'Ability to work independently and as part of a team.'),
                  _buildBulletPoint('Valid driver\'s license.'),
                ],
              ),
            ),
            16.hb,
            CustomText(
              title: 'How to Apply',
              fontWeight: FontWeight.bold,
              fontSize: 12.sp,
              textColor: AppColors.textLightBlackColor.withOpacity(0.8),
            ),
            SizedBox(height: 8.sp),
            Container(
              height: 200.sp,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.fadedTextColor.withOpacity(0.2),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    CustomText(
                      title:
                          'Please submit your resume and cover letter to [xyz.info@gmail.com]',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.normal,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.8),
                    ),
                    CustomText(
                      title:
                          'We offer a competitive salary and benefits package.',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.8),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          title: "Keywords:",
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          textColor:
                              AppColors.textLightBlackColor.withOpacity(0.8),
                        ),
                        Expanded(
                          child: CustomText(
                            title:
                                " agricultural equipment, technician, repair, maintenance, machinery, farming",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            50.hb,
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyDetails() {
    return const Center(
      child: Text(
        'Company Details Section',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text('• ', style: TextStyle(fontSize: 12.sp)),
        SizedBox(
          width: 3.sp,
        ),
        Expanded(
          child: CustomText(
            title: text,
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
            textColor: AppColors.textLightBlackColor.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}
