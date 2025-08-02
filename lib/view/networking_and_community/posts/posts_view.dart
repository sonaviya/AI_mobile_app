import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/post_widget.dart';

class PostsView extends StatelessWidget {
  const PostsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.primaryColor.withOpacity(0.1),
              ),
            ),
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Share anything you want...',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 11.sp,
                    color: AppColors.primaryColor.withOpacity(0.6),
                  ),
                ),
                40.hb,
                Row(
                  children: [
                    Image.asset(
                      Images.photosPng,
                      height: 30.r,
                      width: 30.r,
                    ),
                    6.wb,
                    Image.asset(
                      Images.emojiPng,
                      height: 30.r,
                      width: 30.r,
                    ),
                    6.wb,
                    Image.asset(
                      Images.gifPng,
                      height: 30.r,
                      width: 30.r,
                    ),
                    6.wb,
                    Image.asset(
                      Images.micPng,
                      height: 30.r,
                      width: 30.r,
                    ),
                    const Spacer(),
                    Image.asset(
                      Images.sendPng,
                      height: 30.r,
                      width: 30.r,
                    ),
                  ],
                )
              ],
            ),
          ),
          16.hb,
          Text(
            'Discover',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14.sp,
              color: AppColors.primaryColor,
            ),
          ),
          16.hb,
          const InstagramPostWidget(
            profileImageUrl: 'https://avatar.iran.liara.run/public/38',
            username: 'John Doe',
            postImageUrl:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmpa-OPGCHyX-GPQRrwoR289o79lh94R-ERw&s',
          ),
        ],
      ),
    );
  }
}
