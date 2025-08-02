import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/health_insurance_infos_provider/health_insurance_infos_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class HealthInsuranceGuideDetailsView extends ConsumerWidget {
  const HealthInsuranceGuideDetailsView({super.key});

  static String route = "HealthInsuranceGuideDetailsView";

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              Images.healthInsuranceGuide1,
              width: MediaQuery.of(context).size.width, // Make it full width
              height: 280.h, // Keep height fixed
              fit: BoxFit.cover, // Use cover for better fitting
            ),
          ),
          Positioned(
            top: 50.h,
            right: 0.w,
            left: 0.w,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      Images.whiteBgBack,
                      height: 25.sp,
                      width: 25.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 250.h,
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            Images.questionMarksPng,
                            height: 28.r,
                            width: 28.r,
                          ),
                          8.wb,
                          Text(
                            'Why We Have To Register Health Insurance?',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: AppColors.primaryColorTemp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      16.hb,
                      Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColors.black.withOpacity(0.1),
                          ),
                          color: AppColors.white,
                        ),
                        child: Text(
                          "All residents of Quebec are required to register for health insurance because it is a fundamental component of the province's universal healthcare system.",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.primaryColorTemp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      24.hb,
                      Text(
                        'How To Register Health Insurance in Quebec?',
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: AppColors.primaryColorTemp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      10.hb,
                      _buildTile(
                        description:
                            'Click here to register for health insurance and gain access to essential medical services.',
                        image: Images.healthAssuranceAgencyPng,
                        onTap: () {},
                        title: 'Health Assurance Agency',
                      ),
                      16.hb,
                      Text(
                        'Important Health Insurance Information',
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: AppColors.primaryColorTemp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      16.hb,
                      Consumer(builder: (context, ref, _) {
                        final guideInfos =
                            ref.watch(healthInsuranceInformationsProvider);
                        return Column(
                          children: List.generate(
                            guideInfos.length,
                            (index) {
                              final info = guideInfos[index];

                              return _buildTile(
                                description: info.description,
                                image: info.imagePath,
                                onTap: () {
                                  _launchUrl(info.routePath!);
                                },
                                title: info.title,
                              );
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile({
    required String title,
    required String description,
    required String image,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: const [
            BoxShadow(
              blurRadius: 6,
              color: Color(0xFFecebeb),
            ),
          ],
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30.r),
              child: Image.asset(
                image,
                height: 50.r,
                width: 50.r,
                fit: BoxFit.fill,
              ),
            ),
            16.wb,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 210.w,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                ),
                8.hb,
                SizedBox(
                  width: 210.w,
                  child: Text(
                    description,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      color: AppColors.primaryColorTemp.withOpacity(0.6),
                    ),
                  ),
                ),
                16.hb,
                AppFilledButton(
                  height: 50.h,
                  width: 200.w,
                  onTap: onTap,
                  title: 'Visit Website',
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
