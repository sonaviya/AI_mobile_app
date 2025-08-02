import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/community_support_filter_data_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/widget/discription_number_widget.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';

class CommunitySupportWidget extends StatefulWidget {
  const CommunitySupportWidget({
    super.key,
  });

  @override
  State<CommunitySupportWidget> createState() => _CommunitySupportWidgetState();
}

class _CommunitySupportWidgetState extends State<CommunitySupportWidget> {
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
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                 InkWell(onTap: (){
                    Navigator.pop(context);
          },
                   child: Align(
                    alignment: Alignment.topLeft,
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
                    Images.communitySupportServicePng,
                    fit: BoxFit.cover,
                  ),
                ),
                8.hb,
                Text(textAlign: TextAlign.center,
                  'Community Support Services Available',
                  style: TextStyle(

                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColorTemp,
                  ),
                ),
                16.hb,
                Container( padding: EdgeInsets.all(15.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.healthResourcesTextBg,
                  ),
                  child: Text(
                    'Around a hundred partner community organizations offer support services to help newcomers integrate into Quebec.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColorTemp.withOpacity(0.6),
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                24.hb,
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: HealthOverviewTile(
                description: '',
                title: 'Get Assistance With',
                customChild: Column(
                  children: [
                    DiscriptionNumberWidget(imagePath: Images.oneBg,
                      title: 'Housing',
                      description:
                          "Finding suitable accommodation and understanding tenant rights.",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(imagePath: Images.twoBg,
                      title: 'Administration',
                      description:
                          "Navigating procedures like getting a health insurance card or work permit.",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(imagePath: Images.threeBg,
                      title: 'Personalized Support',
                      description:
                          "Tailored guidance to help you adapt to Quebec life.",
                    ),

                    // 32.hb,
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: CustomTextFormField(
                    //         keyboardType: TextInputType.text,
                    //         validator: (v) {
                    //           return null;
                    //         },
                    //         fillColor: AppColors.white.withOpacity(0.6),
                    //         enabledBorderColor:
                    //             AppColors.black.withOpacity(0.1),
                    //         focusedBorderColor:
                    //             AppColors.black.withOpacity(0.1),
                    //         radius: 100.r,
                    //         hintText: 'Find community support here',
                    //         textAlign: TextAlign.start,
                    //         prefixIcon: Padding(
                    //           padding: EdgeInsets.only(
                    //             left: 12.w,
                    //             top: 16.h,
                    //             bottom: 16.h,
                    //             right: 12.w,
                    //           ),
                    //           child: Image.asset(
                    //             Images.searchIcon,
                    //             height: 12.r,
                    //             width: 12.r,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     10.wb,
                    //     InkWell(
                    //       onTap: () {
                    //         showModalBottomSheet(
                    //           context: context,
                    //           scrollControlDisabledMaxHeightRatio: 0.9,
                    //           shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.only(
                    //               topLeft: Radius.circular(16.r),
                    //               topRight: Radius.circular(16.r),
                    //             ),
                    //           ),
                    //           builder: (context) {
                    //             return const CommunityFilterWidget();
                    //           },
                    //         );
                    //       },
                    //       child: Image.asset(
                    //         Images.filterPng,
                    //         height: 36.h,
                    //         width: 36.w,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // 32.hb,
                    // InkWell(
                    //   onTap: () {},
                    //   child: Image.asset(
                    //     Images.filePng,
                    //     height: 56.h,
                    //     width: 56.w,
                    //   ),
                    // ),
                    // 12.hb,
                    // Text(
                    //   "Please go to filter part for searching",
                    //   style: TextStyle(
                    //     fontSize: 12.sp,
                    //     color: AppColors.primaryColorTemp,
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    // ),
                    // 32.hb,
                   // CommunitySupportFilterDataWidget()
                  ],
                ),
              ),

            ),
          ),
          const Divider(),
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppFilledButton(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const  CommunitySupportFilterDataWidget()
                  ),
                );


              },
              radius: 100.r,
              textSize: 12.sp,
              title: 'Find Community Support',
              height: 50.sp,
            ),
          ),
          12.hb,
          MediaQuery.of(context).padding.bottom.hb,
        ],
      ),
    );
  }
}
