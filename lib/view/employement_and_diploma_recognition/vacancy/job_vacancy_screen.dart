import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_job_offers_list.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_job_vacancy_lists_title.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_job_vacancy_search_and_filter.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_job_vacancy_header.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_recommended_job_list.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_resume_upload_dialog.dart';
import '../unuse_old_widgets_and_screens/unuse_screens/jobs_offers_avalaible_screens.dart';

class JobVacancyScreen extends ConsumerStatefulWidget {
  static const String route = "JobVacancyScreen";

  const JobVacancyScreen({super.key});

  @override
  ConsumerState<JobVacancyScreen> createState() => _JobVacancyScreenState();
}

class _JobVacancyScreenState extends ConsumerState<JobVacancyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(Images.jobBgImg), fit: BoxFit.fill),
        ),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                const BuildJobVacancyHeader(),
                15.hb,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BuildJobVacancySearchAndFilter(),
                    15.hb,
                    BuildJobVacancyListsTitle(
                        title: "Job Offers",
                        onTap: () {
                          // Navigator.pushNamed(
                          //     context, JobOffersAvalaibleScreens.route);
                        }),
                    16.hb,
                    const BuildJobOffersList(),
                    BuildJobVacancyListsTitle(
                        title: "Recommendation for you",
                        textColor: AppColors.primaryColorTemp,
                        onTap: () {
                          // Navigator.pushNamed(
                          //     context, JobOffersAvalaibleScreens.route);
                        }),
                    const BuildRecommendedJobList(),
                    40.hb,
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              insetPadding: EdgeInsets.zero,
                              child: const BuildResumeUploadDialog()
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 116.w,
                        decoration: BoxDecoration(
                          color: AppColors.black,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Center(
                          child: Text(
                            "ADS 2",
                            style: TextStyle(
                              fontSize: 64.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    25.hb,
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
