import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../component_library/assets_names/images_names.dart';
import '../../component_library/colors/app_colors.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  static String route = "NotificationScreen";

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16.0.w),
          children: [
            const AppBarWithArrowIconNew(
                title: "Notification", iconShow: false),
            // Today Section
            _sectionTitle("Today"),

            _notificationTile1(
              title: "Application Submitted",
              subtitle: "Job Agricultural equipment Technician",
            ),
            24.hb,
            _notificationTile1(
              title: "Application Submitted",
              subtitle: "Job Agricultural equipment Technician",
            ),
            24.hb,
            _notificationTile1(
              title: "Application Submitted",
              subtitle: "Job Agricultural equipment Technician",
            ),
            _sectionTitle("Yesterday, 17 Feb 2025"),
            20.hb,
            _notificationTile(
              title: "News",
              subtitle: "Find the right way in immigration",
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF5F6368)),
      ),
    );
  }

  Widget _notificationTile({
    required String title,
    required String subtitle,
  }) {
    return SizedBox(
        height: 45.h,
        // children: [
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Center(
                  //     child: Icon(Icons.circle,
                  //         color: const Color(0xFF0D1F51), size: 12.w)),
                  12.wb,
                  Center(
                      child: Image.asset(Images.newsIcon,
                          height: 32.h, width: 32.w)),
                  12.wb,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColorTemp),
                        ),
                        Expanded(
                          child: Text(
                            subtitle,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF5F6368)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "1 hour ago",
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColorTemp),
                  ),
                ],
              ),
            ),
          ],
        )
      // ],
    );
  }

  Widget _notificationTile1({
    required String title,
    required String subtitle,
  }) {
    return SizedBox(
        height: 45.h,
        // children: [
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                      child: Icon(Icons.circle,
                          color: const Color(0xFF0D1F51), size: 12.w)),
                  12.wb,
                  Center(
                      child: Image.asset(Images.checkBoxImg,
                          height: 32.h, width: 32.w)),
                  12.wb,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColorTemp),
                        ),
                        Expanded(
                          child: Text(
                            subtitle,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF5F6368)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "1 hour ago",
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColorTemp),
                  ),
                ],
              ),
            ),
          ],
        )
        // ],
        );
  }
}
