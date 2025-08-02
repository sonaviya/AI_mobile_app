import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class PeopleNearbySheet extends StatefulWidget {
  const PeopleNearbySheet({super.key});

  @override
  State<PeopleNearbySheet> createState() => _PeopleNearbySheetState();
}

class _PeopleNearbySheetState extends State<PeopleNearbySheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 19.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const BackButtonWidget(),
              Text(
                "People Nearby",
                style: TextStyle(
                  color: AppColors.primaryColor.withOpacity(0.6),
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
              28.wb,
            ],
          ),
        ),
        40.hb,
        Container(
          height: 70.r,
          width: 70.r,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.greya7, width: 3.w),
            borderRadius: BorderRadius.circular(100.r),
            color: AppColors.primaryColor,
          ),
          child: Padding(
            padding: EdgeInsets.all(10.r),
            child: Image.asset(
              Images.nearbyLocation,
              color: AppColors.white,
              height: 32.r,
              width: 32.r,
            ),
          ),
        ),
        10.hb,
        SizedBox(
          width: 160.w,
          child: Text(
            "Find people near you just by your location",
            style: TextStyle(
              color: AppColors.hintGrey,
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        20.hb,
        Divider(
          color: AppColors.lightWhite,
          thickness: 5,
        ),
        16.hb,
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "People nearby",
                  style: TextStyle(
                    color: AppColors.primaryColor.withOpacity(0.6),
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                  ),
                ),
                20.hb,
                ListTile(
                  leading: Image.asset(
                    Images.selfVisiblePng,
                    height: 24.r,
                    width: 24.r,
                  ),
                  title: Text(
                    "Make my self visible",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                _buildCard(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard() {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: ListTile(
        leading: CachedNetworkImage(
          imageUrl: 'https://avatar.iran.liara.run/public/38',
          height: 38.r,
          width: 38.r,
        ),
        title: Text(
          "Albert Robinshon",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
          ),
        ),
        subtitle: Text(
          "1.5 km away",
          style: TextStyle(
            color: AppColors.primaryColor.withOpacity(0.6),
            fontWeight: FontWeight.w400,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }
}
