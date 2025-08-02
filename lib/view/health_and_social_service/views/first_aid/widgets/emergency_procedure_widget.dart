import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';

class EmergencyProcedureWidget extends StatefulWidget {
  const EmergencyProcedureWidget({
    super.key,
  });

  @override
  State<EmergencyProcedureWidget> createState() =>
      _EmergencyProcedureWidgetState();
}

class _EmergencyProcedureWidgetState extends State<EmergencyProcedureWidget> {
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
              child:  InkWell(
                onTap: (){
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
              backgroundColor: Colors.transparent,
              radius: 64.r,
              child: Image.asset(
                Images.emergencyProcedurePng,
                height: 80.r,
                width: 80.r,
              ),
            ),
            8.hb,
            Text(
              'Emergency Procedures',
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
                'These procedures are essential for emergency care. They help stabilize patients and prevent complications.',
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
                    HealthOverviewTile(
                      description: '',
                      title: '1. Nasal Spray',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Steps of Nasal Spray',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColorTemp,
                            ),
                          ),
                          10.hb,
                          _buildBulletPointText('Place the person on their back.'),
                          _buildBulletPointText('Insert the tip of the spray into one nostril'),
                          _buildBulletPointText('Press the plunger firmly to release the dose.'),
                        ],
                      ),
                    ),
                    12.hb,
                    HealthOverviewTile(
                      description: '',
                      title: '2. Injection',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Steps of Injection',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColorTemp,
                            ),
                          ),
                          10.hb,
                          _buildBulletPointText(
                            ' Remove the needle cap.'
                          ),
                          _buildBulletPointText(
                              ' Inject naloxone into a muscle (thigh)'
                          ),
                          _buildBulletPointText(
                              'Slowly push the plunger to administer the medication.'
                          ),
                        ],
                      ),
                    ),
                    12.hb,
                    HealthOverviewTile(
                      description: '',
                      title: '3. Follow Up',
                      customChild: Column(
                        children: [
                          _buildCard(
                            title: 'Evaluate Response',
                            description:
                                "If the person doesn't wake up after 2-3 minutes, administer a second dose if available.",
                          ),
                          12.hb,
                          _buildCard(
                            title: 'Recovery Position',
                            description:
                                "Place the person on their side in the recovery position to prevent choking.",
                          ),
                          12.hb,
                          _buildCard(
                            title: 'Stay with the Person',
                            description:
                                "Monitor their condition until help arrives.",
                          ),
                          12.hb,
                          _buildCard(
                            title: 'Inform Emergency Services',
                            description:
                                "When help arrives, provide details about the situation, naloxone dose, and the person's response.",
                          ),
                          12.hb,
                          _buildCard(
                            title: 'Replace Naloxone Kit',
                            description:
                                "If you used your naloxone kit, replace it.",
                          ),
                        ],
                      ),
                    ),
                    12.hb,
                    MediaQuery.of(context).padding.bottom.hb,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Custom Widget for Bullet Point + Text
  Widget _buildBulletPointText(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6.w, // Small brown dot
          height: 6.w,
          margin: EdgeInsets.only(top: 5.h, right: 6.w), // Adjust spacing
          decoration: BoxDecoration(
            color: AppColors.lightBlackColor1,
            shape: BoxShape.circle,
          ),
        ),
        Expanded( // Ensures text wraps properly
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primaryColorTemp.withOpacity(0.8),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard({
    required String title,
    required String description,
  }) {
    return Container(
      padding: EdgeInsets.all(8.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backGroundFadedColor,
        borderRadius: BorderRadius.circular(8.r),
          // border: Border.all(
          //   color: AppColors.primaryColorTemp.withOpacity(0.1),
          // ),
      ),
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
          10.hb,
          Text(
            description,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primaryColorTemp.withOpacity(0.8),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
