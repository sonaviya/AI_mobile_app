import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

class RatingBarWidget extends StatefulWidget {
  const RatingBarWidget({
    super.key,
    this.enabled = false,
    this.rating = 3,
  });

  final bool enabled;
  final double rating;

  @override
  State<RatingBarWidget> createState() => _RatingBarWidgetState();
}

class _RatingBarWidgetState extends State<RatingBarWidget> {
  @override
  Widget build(BuildContext context) {
    return widget.enabled
        ? RatingBar(
            filledIcon: Icons.star,
            halfFilledIcon: Icons.star_half,
            emptyIcon: Icons.star,
            emptyColor: AppColors.lightGrey,
            filledColor: AppColors.yellow,
            size: 24.r,
            onRatingChanged: (value) => debugPrint('$value'),
            initialRating: widget.rating,
            maxRating: 5,
            isHalfAllowed: true,
          )
        : RatingBar.readOnly(
            filledIcon: Icons.star,
            halfFilledIcon: Icons.star_half,
            emptyIcon: Icons.star,
            emptyColor: AppColors.lightGrey,
            filledColor: AppColors.yellow,
            size: 16.r,
            initialRating: widget.rating,
            maxRating: 5,
            isHalfAllowed: true,
          );
  }
}
