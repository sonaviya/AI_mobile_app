import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/rating_bar.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class WriteReviewSheet extends StatelessWidget {
  const WriteReviewSheet({super.key});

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
                "Write A Review",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
              28.wb,
            ],
          ),
          27.hb,
          Text(
            "How was your experience with Lawyer John Doe?",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
              fontSize: 14.sp,
            ),
          ),
          14.hb,
          RatingBarWidget(
            enabled: true,
          ),
          16.hb,
          Text(
            "Reminder message",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
            ),
          ),
          12.hb,
          CustomTextFormField(
            keyboardType: TextInputType.text,
            validator: (v) {},
            fillColor: AppColors.lightWhite,
            enabledBorderColor: AppColors.borderGrey,
            focusedBorderColor: AppColors.borderGrey,
            hintText: 'Add the reminder message here...',
            textAlign: TextAlign.start,
            minLine: 5,
            maxLines: 5,
            contentPadding: EdgeInsets.only(
              left: 8.w,
              right: 8.w,
              top: 12.h,
            ),
            hintTextStyle: TextStyle(
              fontSize: 12.sp,
              color: AppColors.hintGrey,
            ),
          ),
          21.hb,
          const Spacer(),
          16.hb,
          AppFilledButton(
            onTap: () {
              Navigator.of(context).pop();
            },
            title: 'Submit',
            color: AppColors.primaryColor,
            textColor: AppColors.white,
            radius: 8,
            height: 32,
          ),
          16.hb,
          MediaQuery.of(context).padding.bottom.hb,
        ],
      ),
    );
  }
}
