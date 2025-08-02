import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_dropdown.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class AddNewToDoWidget extends StatefulWidget {
  const AddNewToDoWidget({super.key});

  @override
  State<AddNewToDoWidget> createState() => _AddNewToDoWidgetState();
}

class _AddNewToDoWidgetState extends State<AddNewToDoWidget> {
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
                  18.hb,
                  Text(
                    "Task Title",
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
                      hintText: 'Enter task title here....',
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
                    "Task descriptions",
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
                      hintText: 'Enter task descriptions here...',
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
                    "Task Category",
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
                    color: AppColors.lightWhite,
                    title: (title) {
                      return title ?? '';
                    },
                    items: const [
                      'Work',
                      'Work 1',
                      'Work 2',
                      'Work 3',
                    ],
                    hint: 'Work',
                    hintStyle: TextStyle(
                      color: AppColors.hintGrey,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Task Priority",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor1,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                  8.hb,
                  AppDropdownWidget<String>(
                    onChanged: (v) {},
                    borderColor: AppColors.borderGrey,
                    borderRadius: 10,
                    color: AppColors.lightWhite,
                    title: (title) {
                      return title ?? '';
                    },
                    items: const [
                      'Priority 1',
                      'Priority 2',
                      'Priority 3',
                      'Priority 3',
                    ],
                    hint: 'Priority 1',
                    hintStyle: TextStyle(
                      color: AppColors.hintGrey,
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                    ),
                  ),
                  18.hb,
                  Text(
                    "Due Date",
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
                            "Repeat the reminder",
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
                            trackColor: WidgetStateProperty.all(
                                AppColors.textLightBlackColor),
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
                                      selectedDays[index] = !selectedDays[
                                          index]; // Toggle selection
                                    });
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 8.h,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColors.black.withOpacity(0.1),
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                      color: selectedDays[index]
                                          ? AppColors.textLightBlackColor1
                                          : AppColors.white,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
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
                    color: AppColors.lightWhite,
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
                        "Task Details",
                        style: TextStyle(
                          color: AppColors.textLightBlackColor1,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.lightWhite,
                          border: Border.all(
                            color: AppColors.borderGrey,
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.add,
                                color: AppColors.textLightBlackColor1,
                                size: 16.r,
                              ),
                              Text(
                                "Sub task",
                                style: TextStyle(
                                  color: AppColors.textLightBlackColor
                                      .withOpacity(0.6),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  8.hb,
                  Row(
                    children: [
                      Text(
                        "Sub Tasks",
                        style: TextStyle(
                          color: AppColors.textLightBlackColor1,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: AppColors.primaryColor,
                        ),
                        child: Text(
                          '0/1',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      // Container(
                      //   decoration:BoxDecoration(
                      //     color: AppColors.lightWhite,
                      //     border: Border.all(
                      //       color: AppColors.borderGrey,
                      //     ),
                      //     borderRadius: BorderRadius.circular(20.r),
                      //   ),
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(5.0),
                      //     child: Row(
                      //       children: [
                      //         Icon(Icons.add, color: AppColors.textLightBlackColor1, size: 16.r,),
                      //         Text(
                      //           "New",
                      //           style: TextStyle(
                      //             color: AppColors.textLightBlackColor.withOpacity(0.6),
                      //             fontWeight: FontWeight.w400,
                      //             fontSize: 14.sp,
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      // Spacer(),
                      // Icon(Icons.more_vert_rounded) // More options
                    ],
                  ),
                  8.hb,
                  Text(
                    "Task Name",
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
                      hintText: 'Enter task title here....',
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
                    "Task descriptions",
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
                      hintText: 'Enter task descriptions here...',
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
                  8.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Image.asset(
                        Images.sendIcon,
                        height: 50.h,
                        width: 50.w,
                      )
                    ],
                  ),
                  // 8.hb,
                  // Row(
                  //   children: [
                  //     Container(
                  //       height: 25,
                  //       width: 25,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(100.r),
                  //         border: Border.all(
                  //           color: AppColors.black,
                  //         ),
                  //       ),
                  //     ),
                  //     SizedBox(
                  //       width: 8.w,
                  //     ),
                  //     Expanded(
                  //       child: Text(
                  //         "Finish finance weekly report",
                  //         style: TextStyle(
                  //           color: AppColors.textLightBlackColor2,
                  //           fontWeight: FontWeight.w400,
                  //           fontSize: 14.sp,
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // 8.hb,
                  // Row(
                  //   children: [
                  //     Container(
                  //       child: Image.asset(
                  //         Images.delete,
                  //         height: 25,
                  //         width: 25,
                  //         fit: BoxFit.cover,
                  //       ),
                  //     ),
                  //     SizedBox(
                  //       width: 8.w,
                  //     ),
                  //     Expanded(
                  //       child: Text(
                  //         "I have to finish finance weekly report, and will store it in my google account",
                  //         style: TextStyle(
                  //           color: AppColors.textLightBlackColor2.withOpacity(0.6),
                  //           fontWeight: FontWeight.w400,
                  //           fontSize: 14.sp,
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  40.hb,
                ],
              ),
            ),
            Container(
              height: 90,
              color: AppColors.white,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: AppFilledButton(
                onTap: () {},
                title: 'Save',
                width: double.infinity,
                height: 50,
                radius: 8,
                textSize: 14.sp,
                color: AppColors.textLightBlackColor1,
                textColor: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
