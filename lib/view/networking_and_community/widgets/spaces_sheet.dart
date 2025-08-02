import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class SpacesSheet extends StatefulWidget {
  const SpacesSheet({super.key});

  @override
  State<SpacesSheet> createState() => _SpacesSheetState();
}

class _SpacesSheetState extends State<SpacesSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 19.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const BackButtonWidget(),
              Text(
                "Spaces",
                style: TextStyle(
                  color: AppColors.primaryColor.withOpacity(0.6),
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
              28.wb,
            ],
          ),
          24.hb,
          Text(
            "Happening Now",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.8),
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          8.hb,
          Text(
            "Spaces going on right now",
            style: TextStyle(
              color: AppColors.hintGrey,
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
            ),
          ),
          20.hb,
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  _buildCard(
                    title: "Trending in spaces",
                    imagePath: Images.trendingPng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Entertainment",
                    imagePath: Images.trendingPng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Arts and Culture",
                    imagePath: Images.artsAndCulturePng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Technology",
                    imagePath: Images.technologyPng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Sports",
                    imagePath: Images.sportsPng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Business and Finance",
                    imagePath: Images.businessAndFinancePng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Music",
                    imagePath: Images.musicPng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "News",
                    imagePath: Images.newsPng,
                    onTap: () {},
                  ),
                  _buildCard(
                    title: "Science",
                    imagePath: Images.sciencePng,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String imagePath,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  Images.livePng,
                  height: 16.r,
                  width: 16.r,
                ),
                8.wb,
                Text(
                  "LIVE",
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.more_vert,
                  size: 16.h,
                  color: AppColors.white,
                )
              ],
            ),
            14.5.hb,
            Text(
              "Monkey POX (MPOX) Virus",
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
              ),
            ),
            14.hb,
            Row(
              children: [
                SizedBox(
                  width: 64.w,
                  child: Stack(
                    children: [
                      Container(
                        height: 35.r,
                        width: 35.r,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          border: Border.all(color: Colors.white),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: 'https://avatar.iran.liara.run/public/38',
                        ),
                      ),
                      Positioned(
                        left: 18.w,
                        child: Container(
                          height: 35.r,
                          width: 35.r,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100.r),
                            border: Border.all(color: Colors.white),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: 'https://avatar.iran.liara.run/public/38',
                          ),
                        ),
                      ),
                      Positioned(
                        left: 32.w,
                        child: Container(
                          height: 35.r,
                          width: 35.r,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100.r),
                            border: Border.all(color: Colors.white),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: 'https://avatar.iran.liara.run/public/38',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                8.wb,
                Text(
                  "+34 Listening",
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
            27.hb,
            Row(
              children: [
                Container(
                  height: 36.r,
                  width: 36.r,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    border: Border.all(
                      color: Colors.white,
                      width: 2.w,
                    ),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: 'https://avatar.iran.liara.run/public/38',
                  ),
                ),
                6.wb,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "HOST",
                      style: TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                        letterSpacing: 0.3,
                      ),
                    ),
                    4.hb,
                    Row(
                      children: [
                        Text(
                          "Harvey Specter",
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 12.sp,
                            letterSpacing: 0.3,
                          ),
                        ),
                        4.wb,
                        Icon(
                          Icons.circle,
                          color: AppColors.white,
                          size: 8.r,
                        ),
                        4.wb,
                        Text(
                          "@harveyspecter.official",
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 12.sp,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
