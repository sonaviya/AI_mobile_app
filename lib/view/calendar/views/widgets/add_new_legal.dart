import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_dropdown.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class AddNewALegalWidget extends StatefulWidget {
  const AddNewALegalWidget({super.key});

  @override
  State<AddNewALegalWidget> createState() =>
      _AddNewALegalWidgetState();
}

class _AddNewALegalWidgetState extends State<AddNewALegalWidget> {
  bool isRepeatEnabled = false;
  bool isReminderEnabled = false;
  List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];
  List<bool> selectedDays = List.generate(7, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Stack(
                        children: [
                          Image.asset(
                            Images.appointmentsPng,
                            height: 60.r,
                            width: 60.r,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Image.asset(
                              Images.editCalenderImg,
                              height: 24.r,
                              width: 24.r,
                            ),
                          ),
                        ],
                      ),
                      9.wb,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Legal document title",
                            style: TextStyle(
                              color: AppColors.textLightBlackColor2,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          8.hb,
                          SizedBox(
                            width: 266.w,
                            height: 36.h,
                            child: CustomTextFormField(
                              validator: (v) {},
                              fillColor: Colors.transparent,
                              hintText: 'Enter the title here...',
                              textAlign: TextAlign.left,
                              textColor: AppColors.textLightBlackColor,
                              enabledBorderColor: AppColors.borderGrey,
                              focusedBorderColor: AppColors.borderGrey,
                              hintTextStyle: TextStyle(
                                color: AppColors.hintGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  18.hb,
                  Text(
                    "Legal document descriptions",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    child: CustomTextFormField(
                      validator: (v) {},
                      fillColor: Colors.transparent,
                      hintText: 'Enter the descriptions here...',
                      textAlign: TextAlign.left,
                      textColor: AppColors.textLightBlackColor,
                      enabledBorderColor: AppColors.borderGrey,
                      focusedBorderColor: AppColors.borderGrey,
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  18.hb,
                  Text(
                    "Legal document expired date",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    child: CustomTextFormField(
                      validator: (v) {},
                      fillColor: Colors.transparent,
                      hintText: 'Enter the date here...',
                      textColor: AppColors.textLightBlackColor,
                      enabledBorderColor: AppColors.borderGrey,
                      focusedBorderColor: AppColors.borderGrey,
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Upload document (optional)",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    child: CustomTextFormField(
                      validator: (v) {},
                      fillColor: Colors.transparent,
                      hintText: 'Upload legal document here...',
                      textColor: AppColors.textLightBlackColor,
                      enabledBorderColor: AppColors.borderGrey,
                      focusedBorderColor: AppColors.borderGrey,
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Reminder date",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    child: CustomTextFormField(
                      validator: (v) {},
                      fillColor: Colors.transparent,
                      hintText: 'Enter reminder date here...',
                      textColor: AppColors.textLightBlackColor,
                      enabledBorderColor: AppColors.borderGrey,
                      focusedBorderColor: AppColors.borderGrey,
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Repeat",
                            style: TextStyle(
                              color: AppColors.textLightBlackColor1,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          Switch(
                            value: isRepeatEnabled,
                            activeColor: AppColors.green2,
                            inactiveThumbColor: AppColors.textLightBlackColor,
                            trackColor: WidgetStateProperty.all(AppColors.textLightBlackColor),
                            onChanged: (v) {
                              setState(
                                    () {
                                  isRepeatEnabled = v;
                                },
                              );
                            },
                          ),
                        ],
                      ),
                      8.hb,
                      if (isRepeatEnabled)
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: days.asMap().entries.map((entry) {
                              String day = entry.value;
                              int index = entry.key;
                              return Padding(
                                padding: EdgeInsets.only(right: 8.0),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(10.0),
                                  onTap: () {
                                    setState(() {
                                      selectedDays[index] =
                                      !selectedDays[index]; // Toggle selection
                                    });
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 8.h,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color:
                                        AppColors.black.withOpacity(0.1),
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                      color: selectedDays[index]
                                          ? AppColors.textLightBlackColor1
                                          : AppColors.white,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          day.toUpperCase().substring(0, 3),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14.sp,
                                            color: selectedDays[index]
                                                ? Colors.white
                                                : AppColors.primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                    ],
                  ),
                  18.hb,
                  Text(
                    "Repeat Every?",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor1,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  AppDropdownWidget<String>(
                    onChanged: (v) {},
                    borderColor: AppColors.borderGrey,
                    borderRadius: 10,
                    title: (title) {
                      return title ?? '';
                    },
                    items: const [
                      'Day',
                      'Week',
                      'Month',
                      'Year',
                    ],
                    hint: 'Repeat',
                    hintStyle: TextStyle(
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Reminder message",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    child: CustomTextFormField(
                      validator: (v) {},
                      fillColor: Colors.transparent,
                      hintText: 'Add the reminder message here...',
                      textColor: AppColors.textLightBlackColor,
                      enabledBorderColor: AppColors.borderGrey,
                      focusedBorderColor: AppColors.borderGrey,
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Renew the reminder",
                        style: TextStyle(
                          color: AppColors.textLightBlackColor1,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      Switch(
                        value: isReminderEnabled,
                        activeColor: AppColors.green2,
                        inactiveThumbColor: AppColors.textLightBlackColor,
                        trackColor: WidgetStateProperty.all(AppColors.textLightBlackColor),
                        onChanged: (v) {
                          setState(
                                () {isReminderEnabled = v;
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  24.hb,

                  12.hb,
                  MediaQuery.of(context).padding.bottom.hb,
                ],
              ),
            ),
            Container(
              height: 90,
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
              child: AppFilledButton(
                onTap: () {},
                title: 'Save',
                width: double.infinity,
                height: 50,
                radius: 8,
                color: AppColors.textLightBlackColor1,
                textColor: AppColors.white,
                textSize: 14.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
