import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/rating_bar.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/professional_contact/widgets/write_review_sheet.dart';

import '../../../city_guide/views/review_list/widgets/reviews_list.dart';

class ReviewsSection extends StatelessWidget {
  const ReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        25.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Reviews (105)",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  15.hb,
                  Row(
                    children: [
                      Text(
                        "4.5",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                        ),
                      ),
                      4.wb,
                      Text(
                        "(Average Rating)",
                        style: TextStyle(
                          color: AppColors.primaryColor.withOpacity(0.6),
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  10.hb,
                  const RatingBarWidget(
                    enabled: false,
                    rating: 4.5,
                  )
                ],
              ),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(100.r),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.r),
                        topRight: Radius.circular(16.r),
                      ),
                    ),
                    builder: (context) {
                      return const WriteReviewSheet();
                    },
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(5.r),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.black.withOpacity(0.1)),
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor:
                            AppColors.primaryColor.withOpacity(0.1),
                        child: Image.asset(Images.writePng),
                      ),
                      9.wb,
                      Text(
                        "Write a review",
                        style: TextStyle(
                          color: AppColors.primaryColor.withOpacity(0.6),
                          fontSize: 12.sp,
                        ),
                      ),
                      2.wb,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Divider(
          color: AppColors.white,
          thickness: 8.w,
        ),
        16.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: ReviewsList(
            reviews: [
              // ReviewModel(
              //   id: 1,
              //   userImage: 'https://avatar.iran.liara.run/public/32',
              //   username: 'Harvey S.',
              //   date: '27 July 2024',
              //   comments:
              //       'It is a good place, lots of parking and walking space. The prices are not that good in all stores, there are good deals in some others.',
              //   rating: 5,
              //   gallery: [],
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
