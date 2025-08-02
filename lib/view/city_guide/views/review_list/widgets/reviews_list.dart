import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:ir_mobile_app/api_model_classes/PlaceDetailModel.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/rating_bar.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class ReviewsList extends ConsumerWidget {
  const ReviewsList({required this.reviews, super.key});

  final List<Review> reviews;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: List.generate(
        reviews.length,
        (index) {
          final review = reviews[index];
          String formatDateTime(String dateTimeString) {
            DateTime dateTime =
                DateTime.parse(dateTimeString); // Parse string to DateTime
            return DateFormat('d MMMM yyyy')
                .format(dateTime); // Format DateTime
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        height: 54.r,
                        width: 54.r,
                        child: CircleAvatar(
                          backgroundColor: AppColors.primaryColor,
                          child: Text(
                            review.authorName![0],
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      3.wb,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            review.authorName!,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.textLightBlackColor,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          8.hb,
                          Text(
                            formatDateTime(DateTime.fromMillisecondsSinceEpoch(
                                    review.time! * 1000)
                                .toLocal() // Convert to local timezone
                                .toString()),
                            style: TextStyle(
                              fontSize: 16.sp,
                              color:
                                  AppColors.primaryColorTemp.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      RatingBarWidget(
                          rating: double.parse(review.rating!.toString())),
                      Text(
                        review.rating.toString(),
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textLightBlackColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              12.hb,
              Text(
                review.text!,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.primaryColorTemp,
                ),
              ),
              12.hb,
            ],
          );
        },
      ),
    );
  }
}
