import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_info_row.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_language_row.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/app_filled_button.dart';

class JobSpecificationScreen extends StatefulWidget {
  static const route = "JobSpecificationScreen";

  const JobSpecificationScreen({super.key});

  @override
  State<JobSpecificationScreen> createState() => _JobSpecificationScreenState();
}

class _JobSpecificationScreenState extends State<JobSpecificationScreen> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0;

  void _changeSection(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios),
                  ),
                  const Icon(Icons.more_vert),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      children: [
                        // Job Specification Section
                        SingleChildScrollView(
                          padding: EdgeInsets.all(16.w),
                          child: _jobSpecificationSection(),
                        ),
                        // Job Information Section
                        SingleChildScrollView(
                          padding: EdgeInsets.all(16.w),
                          child: _jobInformationSection(),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppFilledButton(
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.5),
                              blurRadius: 10.r,
                              offset: const Offset(0, 5),
                            )
                          ],
                          color: _selectedIndex == 0
                              ? AppColors.jobBtnBackgroundColor
                              : AppColors.white,
                          height: 50.sp,
                          width: 150.sp,
                          radius: 15.r,
                          onTap: () => _changeSection(0),
                          title: "Job Specifications",
                          textSize: 14.sp,
                          textColor: _selectedIndex == 0
                              ? AppColors.white
                              : AppColors.jobNavTextColor,
                        ),
                        SizedBox(width: 10.w),
                        AppFilledButton(
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.5),
                              blurRadius: 10.r,
                              offset: const Offset(0, 5),
                            )
                          ],
                          color: _selectedIndex == 1
                              ? AppColors.jobBtnBackgroundColor
                              : AppColors.white,
                          height: 50.sp,
                          width: 150.sp,
                          radius: 15.r,
                          onTap: () => _changeSection(1),
                          title: "Job Information",
                          textSize: 14.sp,
                          textColor: _selectedIndex == 1
                              ? AppColors.white
                              : AppColors.jobNavTextColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Job Specification Section
  Widget _jobSpecificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              // Google Logo
              Image.asset(
                Images.jobGoogle,
                height: 50.h,
              ),
              SizedBox(height: 10.h),

              // Job Title
              Text(
                "Software Developer Engineer II",
                style: TextStyle(
                  color: AppColors.introTextColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 5.h),

              // Company Name & Time
              Text(
                "Google Inc.",
                style: TextStyle(
                    fontSize: 16.sp, color: AppColors.jobNavTextColor),
              ),
              Text(
                "1 hour ago",
                style: TextStyle(
                    fontSize: 14.sp, color: AppColors.jobSearchTextColor),
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),

        // Apply Button
        Center(
          child: AppFilledButton(
            height: 50.sp,
            width: 150.sp,
            radius: 100.r,
            onTap: () {},
            title: "Apply this Job",
            textSize: 14.sp,
          ),
        ),
        SizedBox(height: 20.h),
        Text(
          "Job Description",
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.introTextColor),
        ),
        SizedBox(height: 10.h),
        Text(
          "We are seeking a skilled Agricultural Equipment Technician to join our team. The successful candidate will be responsible for maintaining, repairing, and servicing a variety of agricultural machinery.",
          style: TextStyle(fontSize: 14.sp, color: AppColors.jobNavTextColor),
        ),
        SizedBox(height: 20.h),

        // Key Responsibilities
        Text(
          "Key Responsibilities",
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.introTextColor),
        ),
        SizedBox(height: 10.h),
        ...[
          "Diagnose equipment malfunctions using diagnostic tools and technical manuals.",
          "Repair or replace defective parts and components.",
          "Perform routine maintenance, including inspections, cleaning, and lubrication.",
          "Operate agricultural equipment to test repaired systems.",
          "Adhere to safety protocols and regulations.",
        ].map((text) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle,
                      size: 8.sp, color: AppColors.lightBlackColor1),
                  SizedBox(width: 10.w),
                  Expanded(
                      child: Text(text,
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.jobNavTextColor))),
                ],
              ),
            )),
        SizedBox(height: 20.h),

        // Qualifications Section
        Text(
          "Qualifications",
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.introTextColor),
        ),
        SizedBox(height: 10.h),
        ...[
          "Technical diploma or equivalent experience in agricultural equipment repair.",
          "Strong mechanical and electrical aptitude.",
          "Proficiency in using diagnostic tools and equipment.",
          "Ability to work independently and as part of a team.",
          "Valid driver's license."
        ].map((text) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle,
                      size: 8.sp, color: AppColors.lightBlackColor1),
                  SizedBox(width: 10.w),
                  Expanded(
                      child: Text(text,
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.jobNavTextColor))),
                ],
              ),
            )),
        SizedBox(height: 20.h),

        // How to Apply Section
        Text(
          "How to Apply?",
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.introTextColor),
        ),
        SizedBox(height: 10.h),

        RichText(
          text: TextSpan(
            style: TextStyle(fontSize: 14.sp, color: AppColors.jobNavTextColor),
            children: [
              const TextSpan(
                  text:
                      "Please apply via this job vacancy app or submit your resume and cover letter to "),
              TextSpan(
                text: "xyz.info@gmail.com",
                style: TextStyle(
                  color: AppColors.jobEmailTextColor,
                  // Color for the email
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextSpan(
                text: ". We offer a competitive salary and benefits package:",
                style: TextStyle(
                    fontSize: 14.sp, color: AppColors.jobNavTextColor),
              ),
            ],
          ),
        ),

        SizedBox(
          height: 10.h,
        ),
        ...[
          "Agricultural equipment",
          "Technician",
          "Repair",
          "Maintenance",
          "Machinery",
          "Farming"
        ].map((text) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle,
                      size: 8.sp, color: AppColors.lightBlackColor1),
                  SizedBox(width: 10.w),
                  Expanded(
                      child: Text(text,
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.jobNavTextColor))),
                ],
              ),
            )),
        SizedBox(height: 20.h),
        // Bottom Navigation
      ],
    );
  }

  // Job Information Section
  Widget _jobInformationSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          // Job Details Header (Logo, Job Title, Company)
          Center(
            child: Column(
              children: [
                // Google Logo
                Image.asset(
                  Images.jobGoogle,
                  height: 50.h,
                ),
                SizedBox(height: 10.h),

                // Job Title
                Text(
                  "Software Developer Engineer II",
                  style: TextStyle(
                    color: AppColors.introTextColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 5.h),

                // Company Name & Time
                Text(
                  "Google Inc.",
                  style: TextStyle(
                      fontSize: 16.sp, color: AppColors.jobNavTextColor),
                ),
                Text(
                  "1 hour ago",
                  style: TextStyle(
                      fontSize: 14.sp, color: AppColors.jobSearchTextColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),

          // Apply Button
          Center(
            child: AppFilledButton(
              height: 50.sp,
              width: 150.sp,
              radius: 100.r,
              onTap: () {},
              title: "Apply this Job",
              textSize: 14.sp,
            ),
          ),
          20.hb,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildInfoRow(
                  title: "Location",
                  imagePath: Images.jobDetailLocation,
                  value: "Montreal, Quebec City"),
              BuildInfoRow(
                  title: "Work Type",
                  imagePath: Images.jobDetailWorkType,
                  value: "On Site"),
              BuildInfoRow(
                  title: "Experience Level",
                  imagePath: Images.jobDetailBag,
                  value: "1 - 2 Years of Experience"),
              BuildInfoRow(
                  title: "Salary Offer",
                  imagePath: Images.jobDetailMoney,
                  value: "\$78/hrs"),
              const BuildLanguageRow(),
            ],
          ),
        ],
      ),
    );
  }
}
