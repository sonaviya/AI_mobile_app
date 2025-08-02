import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';
import '../../../widget/discription_number_widget.dart';

class SupportQuebecWidget extends StatefulWidget {
  const SupportQuebecWidget({
    super.key,
  });

  @override
  State<SupportQuebecWidget> createState() => _SupportQuebecWidgetState();
}

class _SupportQuebecWidgetState extends State<SupportQuebecWidget> {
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
                 Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(onTap: (){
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
                    Images.supportQuebecPng,
                    fit: BoxFit.cover,
                  ),
                ),
                8.hb,
                Text(
                  'Support Quebec',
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
                    'Accompagnement Québec is a free and personalized service designed to facilitate the integration of immigrants.',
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
                title: 'Assistance they  provide',
                customChild: Column(
                  children: [
                    DiscriptionNumberWidget(
                      imagePath: Images.oneBg,
                      title: ' Integration Support',
                      description:
                          "Assistance in understanding and adapting to Quebec culture, finding a job, and accessing essential services.",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(
                      imagePath: Images.twoBg,
                      title: ' French Courses',
                      description:
                          "Access to francization programs to improve French language skills",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(
                      imagePath: Images.threeBg,
                      title: ' Personalized Advice',
                      description:
                          "Individual support to respond to the Registration process: Guide to registering for the service and starting the support process.",
                    ),

                  ],
                ),
              ),
            ),
          ),
          32.hb,
          const Divider(),
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppFilledButton(
              onTap: () {},
              radius: 100.r,
              textSize: 12.sp,
              title: 'Register Now',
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
