import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_dropdown.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/add_topics_sheet.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/spaces_sheet.dart';

class AddSpaceSheet extends StatefulWidget {
  const AddSpaceSheet({super.key});

  @override
  State<AddSpaceSheet> createState() => _AddSpaceSheetState();
}

class _AddSpaceSheetState extends State<AddSpaceSheet> {
  bool _recordSpace = false;

  bool _allowIncognito = false;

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
                "Create Your Space",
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
            "Audience",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
            ),
          ),
          8.hb,
          AppDropdownWidget<String>(
            onChanged: (v) {},
            title: (title) {
              return title ?? '';
            },
            items: [],
            hint: 'Select your audience',
            hintStyle: TextStyle(
              fontSize: 12.sp,
              color: AppColors.hintGrey,
            ),
            color: AppColors.lightWhite,
            borderColor: AppColors.borderGrey,
            borderRadius: 8.r,
          ),
          14.hb,
          Text(
            "What do you want to talk about?",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
            ),
          ),
          8.hb,
          CustomTextFormField(
            keyboardType: TextInputType.text,
            validator: (v) {},
            fillColor: AppColors.lightWhite,
            enabledBorderColor: AppColors.borderGrey,
            focusedBorderColor: AppColors.borderGrey,
            hintText: 'Explain here...',
            textAlign: TextAlign.start,
            hintTextStyle: TextStyle(
              fontSize: 12.sp,
              color: AppColors.hintGrey,
            ),
          ),
          21.hb,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Add topics",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 10.w),
                child: InkWell(
                  borderRadius: BorderRadius.circular(5.r),
                  onTap: () {
                    Navigator.pop(context);

                    showModalBottomSheet(
                      context: context,
                      scrollControlDisabledMaxHeightRatio: 0.9,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.r),
                          topRight: Radius.circular(16.r),
                        ),
                      ),
                      builder: (context) {
                        return const AddTopicsSheet();
                      },
                    );
                  },
                  child: Container(
                    height: 26.r,
                    width: 26.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.r),
                      color: AppColors.yellow.withOpacity(0.3),
                    ),
                    child: Icon(
                      Icons.add,
                      size: 16.r,
                    ),
                  ),
                ),
              )
            ],
          ),
          21.hb,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Record Space",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                ),
              ),
              Switch(
                value: _recordSpace,
                activeColor: AppColors.yellow,
                inactiveThumbColor: AppColors.yellow,
                trackColor: WidgetStateProperty.all(AppColors.black),
                onChanged: (v) {
                  setState(
                    () {
                      _recordSpace = v;
                    },
                  );
                },
              ),
            ],
          ),
          8.hb,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Allow Incognito",
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                ),
              ),
              Switch(
                value: _allowIncognito,
                activeColor: AppColors.yellow,
                inactiveThumbColor: AppColors.yellow,
                trackColor: WidgetStateProperty.all(AppColors.black),
                onChanged: (v) {
                  setState(
                    () {
                      _allowIncognito = v;
                    },
                  );
                },
              ),
            ],
          ),
          const Spacer(),
          const Divider(),
          16.hb,
          AppFilledButton(
            onTap: () {
              showModalBottomSheet(
                context: context,
                scrollControlDisabledMaxHeightRatio: 0.9,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                ),
                builder: (context) {
                  return const SpacesSheet();
                },
              );
            },
            title: 'Start your Space',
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
}
