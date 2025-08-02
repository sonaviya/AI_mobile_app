import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_dropdown.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class AddNewJobInterviewWidget extends StatefulWidget {
  const AddNewJobInterviewWidget({super.key});

  @override
  State<AddNewJobInterviewWidget> createState() =>
      _AddNewJobInterviewWidgetState();
}

class _AddNewJobInterviewWidgetState extends State<AddNewJobInterviewWidget> {
  bool isRepeatEnabled = false;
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
                            Images.jobInterviewPng,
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
                            "Job title",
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
                              hintTextStyle: TextStyle(
                                color: AppColors.hintGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  18.hb,
                  Text(
                    "Job interview description",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  SizedBox(
                    child: CustomTextFormField(
                      validator: (v) {},
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      fillColor: Colors.transparent,
                      hintText: 'Enter the descriptions here...',
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Job Interview Location",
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
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      hintText: 'Enter the job interview location here...',
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Date",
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
                      hintTextStyle: TextStyle(
                        color: AppColors.hintGrey,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                      hintText: 'Enter the event location here...',
                      textAlign: TextAlign.left,
                    ),
                  ),
                  18.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Start",
                            style: TextStyle(
                              color: AppColors.textLightBlackColor2,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          8.hb,
                          SizedBox(
                            width: 161.w,
                            child: CustomTextFormField(
                              validator: (v) {},
                              hintTextStyle: TextStyle(
                                color: AppColors.hintGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                              fillColor: Colors.transparent,
                              hintText: '00:00 AM',
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "End",
                            style: TextStyle(
                              color: AppColors.textLightBlackColor2,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          8.hb,
                          SizedBox(
                            width: 161.w,
                            child: CustomTextFormField(
                              validator: (v) {},
                              hintTextStyle: TextStyle(
                                color: AppColors.hintGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                              fillColor: Colors.transparent,
                              hintText: '00:00 AM',
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ],
                      ),
                    ],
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
                              color: AppColors.textLightBlackColor2,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ),
                          Switch(
                            value: isRepeatEnabled,
                            activeColor: AppColors.yellow,
                            inactiveThumbColor: AppColors.yellow,
                            trackColor: WidgetStateProperty.all(AppColors.black),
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
                                            AppColors.primaryColor.withOpacity(0.4),
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                      color: selectedDays[index]
                                          ? AppColors.primaryColor
                                          : AppColors.white,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          day.toUpperCase().substring(0, 3),
                                          style: TextStyle(
                                            // color: AppColors.textLightBlackColor2,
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
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  AppDropdownWidget<String>(
                    onChanged: (v) {},
                    borderColor: Colors.grey,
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
                      color: AppColors.textLightBlackColor2,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  18.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Add Member",
                        style: TextStyle(
                          color: AppColors.textLightBlackColor2,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      Container(
                        height: 26.r,
                        width: 26.r,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.r),
                          color: AppColors.textLightBlackColor1.withOpacity(0.3),
                        ),
                        child: Icon(
                          Icons.add,
                          size: 16.r,
                        ),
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
              height: 100,
              width: double.infinity,
              color: AppColors.white,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: AppFilledButton(
                  onTap: () {},
                  title: 'Save',
                  width: double.infinity,
                  height: 45,
                  radius: 8,
                  textSize: 14,
                  color: AppColors.textLightBlackColor1,
                  textColor: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
