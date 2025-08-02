import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/search_bar_widget.dart';

class ProfileUsersList extends StatefulWidget {
  const ProfileUsersList({super.key});

  @override
  State<ProfileUsersList> createState() => _ProfileUsersListState();
}

class _ProfileUsersListState extends State<ProfileUsersList> {
  bool _isFollowed = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 19.h,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const BackButtonWidget(),
              Text(
                "Search",
                style: TextStyle(
                  color: AppColors.primaryColor.withOpacity(0.6),
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
              28.wb,
            ],
          ),
          20.hb,
          CustomTextFormField(
            validator: (v) {},
            hintText: 'Search',
            fillColor: AppColors.lightWhite,
            radius: 100,
            enabledBorderColor: AppColors.borderGrey,
            focusedBorderColor: AppColors.borderGrey,
            textAlign: TextAlign.start,
            hintTextStyle: TextStyle(
              fontSize: 12.sp,
              color: AppColors.hintGrey,
            ),
          ),
          20.hb,
          ListTile(
            leading: Image.asset(
              Images.instagramPng,
            ),
            title: Text(
              "Instagram",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Social Media Platform",
                  style: TextStyle(
                    color: AppColors.primaryColor.withOpacity(0.6),
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                  ),
                ),
                4.hb,
                Text(
                  "9.7 M followers",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
            trailing: _isFollowed
                ? AppFilledButton(
                    onTap: () {
                      setState(() {
                        _isFollowed = false;
                      });
                    },
                    title: 'Followed',
                    width: 80,
                    height: 28,
                    color: AppColors.primaryColor,
                    textSize: 10,
                    textColor: AppColors.white,
                    radius: 8,
                  )
                : AppOutlinedButton(
                    onTap: () {
                      setState(() {
                        _isFollowed = true;
                      });
                    },
                    title: 'Follow',
                    width: 80,
                    height: 28,
                    textSize: 10,
                    radius: 8,
                    color: AppColors.primaryColor,
                  ),
          )
        ],
      ),
    );
  }
}
