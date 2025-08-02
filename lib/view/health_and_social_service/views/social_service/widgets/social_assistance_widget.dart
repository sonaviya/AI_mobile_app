import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/widget/discription_widegt.dart';
import 'package:ir_mobile_app/view/support/support_and_advice_main_page.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';

class SocialAssistanceWidget extends StatefulWidget {
  const SocialAssistanceWidget({
    super.key,
  });

  @override
  State<SocialAssistanceWidget> createState() => _SocialAssistanceWidgetState();
}

class _SocialAssistanceWidgetState extends State<SocialAssistanceWidget> {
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
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16.w),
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
                    backgroundColor: AppColors.yellow.withOpacity(0.1),
                    radius: 50.r,
                    child: Image.asset(
                      Images.socialAssistancePng,
                    ),
                  ),
                  8.hb,
                  Text(
                    'Social Assistance',
                    style: TextStyle(
                      fontSize: 20.sp,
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
                      "If you are going through difficult financial times, Quebec's social assistance program can help you cover your essential needs.",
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
                          const HealthOverviewTile(
                            description: '',
                            title: 'Benefits',
                            child: Column(
                              children: [
                                DiscriptionWidget(text: " Rent assistance"),
                                DiscriptionWidget(text: " Food assistance"),
                                DiscriptionWidget(text: " Healthcare coverage"),
                              ],
                            ),
                          ),
                          12.hb,
                          const HealthOverviewTile(
                              description: '',
                              title: 'Eligibility',
                              child: Column(
                                children: [
                                  DiscriptionWidget(
                                      text:
                                          " Unemployed, underemployed, or low-income families"),
                                  DiscriptionWidget(
                                      text:
                                          "Meet income and asset requirements"),
                                ],
                              )),
                          12.hb,
                          const HealthOverviewTile(
                              description: '',
                              title: 'How to Apply',
                              child: Column(
                                children: [
                                  DiscriptionWidget(
                                      text: " Online application"),
                                  DiscriptionWidget(
                                      text: "In-person application"),
                                  DiscriptionWidget(
                                      text: " Required documents"),
                                ],
                              )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(),
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppFilledButton(
              height: 50.sp,
              onTap: () {},
              textSize: 14.sp,
              title: 'Register Now',
              radius: 50.r,
            ),
          ),
          12.hb,
          MediaQuery.of(context).padding.bottom.hb,
        ],
      ),
    );
  }
}
