import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class AddTopicsSheet extends StatefulWidget {
  const AddTopicsSheet({super.key});

  @override
  State<AddTopicsSheet> createState() => _AddTopicsSheetState();
}

class _AddTopicsSheetState extends State<AddTopicsSheet> {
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
                "Add Topics",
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
            "Help people who follow Topics discover your space. Select up to 3",
            style: TextStyle(
              color: AppColors.hintGrey,
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
            ),
          ),
          16.hb,
          Text(
            "Most Popular",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.8),
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          16.hb,
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  _buildTile(
                    title: "Trending in spaces",
                    imagePath: Images.trendingPng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Entertainment",
                    imagePath: Images.trendingPng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Arts and Culture",
                    imagePath: Images.artsAndCulturePng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Technology",
                    imagePath: Images.technologyPng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Sports",
                    imagePath: Images.sportsPng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Business and Finance",
                    imagePath: Images.businessAndFinancePng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Music",
                    imagePath: Images.musicPng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "News",
                    imagePath: Images.newsPng,
                    onTap: () {},
                  ),
                  _buildTile(
                    title: "Science",
                    imagePath: Images.sciencePng,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
          const Divider(),
          16.hb,
          AppFilledButton(
            onTap: () {
              Navigator.pop(context);
            },
            title: 'Save',
            color: AppColors.primaryColor,
            textColor: AppColors.white,
            radius: 8,
            height: 32,
          ),
          16.hb,
        ],
      ),
    );
  }

  Widget _buildTile({
    required String imagePath,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.black.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: ListTile(
          leading: Image.asset(
            imagePath,
            height: 24.r,
            width: 24.r,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
            ),
          ),
          trailing: Icon(
            Icons.chevron_right,
            size: 16.r,
            color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }
}
