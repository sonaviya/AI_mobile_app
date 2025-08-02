import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/rating_bar.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/professional_contact/contact_user_view.dart';

class UserProfileCard extends StatelessWidget {
  const UserProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: () {
        Navigator.pushNamed(context, ContactUserView.route);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      height: 50.r,
                      width: 50.r,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(color: Colors.white),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: 'https://avatar.iran.liara.run/public/38',
                      ),
                    ),
                    Positioned(
                      bottom: 2.h,
                      right: 2.w,
                      child: Container(
                        height: 10.r,
                        width: 10.r,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.white),
                          borderRadius: BorderRadius.circular(108.r),
                          color: AppColors.onlineGreen,
                        ),
                      ),
                    ),
                  ],
                ),
                12.wb,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    12.hb,
                    Row(
                      children: [
                        Text(
                          '5.0',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        4.wb,
                        const RatingBarWidget(
                          rating: 5,
                        ),
                        4.wb,
                        Text(
                          '(626 reviews)',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                    8.hb,
                    Row(
                      children: [
                        Image.asset(
                          Images.locationIcon,
                          height: 16.r,
                          width: 16.r,
                          color: AppColors.primaryColor.withOpacity(0.6),
                        ),
                        4.wb,
                        Text(
                          'New York City, USA',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primaryColor.withOpacity(0.6),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                16.wb,
              ],
            ),
            16.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(
                      Images.experiencePng,
                      height: 26.r,
                      width: 26.r,
                    ),
                    4.wb,
                    Text(
                      "Junior",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                18.wb,
                Row(
                  children: [
                    Image.asset(
                      Images.totalWorksPng,
                      height: 26.r,
                      width: 26.r,
                    ),
                    4.wb,
                    Text(
                      "142 Cases",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                18.wb,
                Row(
                  children: [
                    Image.asset(
                      Images.ratePerHourPng,
                      height: 26.r,
                      width: 26.r,
                    ),
                    4.wb,
                    Text(
                      "\$15/Hours",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            16.hb,
            Text(
              'I’m a senior lawyer associate with 5+ years experienced. I’m willing to help and assist you to solve your problem.',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primaryColor.withOpacity(0.6),
              ),
            ),
            14.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppFilledButton(
                  onTap: () {},
                  title: 'Book Now',
                  width: 148,
                  height: 32,
                  radius: 8,
                  color: AppColors.primaryColor,
                  textColor: AppColors.white,
                ),
                AppOutlinedButton(
                  onTap: () {},
                  title: 'View Profile',
                  width: 148,
                  height: 32,
                  radius: 8,
                  color: AppColors.primaryColor,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
