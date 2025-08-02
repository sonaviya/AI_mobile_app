import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/assets_names/images_names.dart';

class EditAppointmentWidget extends StatefulWidget {
  const EditAppointmentWidget({super.key});

  @override
  State<EditAppointmentWidget> createState() => _EditAppointmentWidgetState();
}

class _EditAppointmentWidgetState extends State<EditAppointmentWidget> {
  final TextEditingController _titleController =
      TextEditingController(text: "ABCD Event");
  final TextEditingController _descriptionController =
      TextEditingController(text: "Summer Events");
  final TextEditingController _locationController = TextEditingController(
      text: "Google Meets: https://xyzgooglemeeting.jobinterview...");
  DateTime _selectedDate = DateTime(2024, 9, 9);
  TimeOfDay _startTime = const TimeOfDay(hour: 10, minute: 30);
  TimeOfDay _endTime = const TimeOfDay(hour: 11, minute: 30);
  bool _isRepeatEnabled = true;
  List<String> daysOfWeek = ["MON", "TUE", "WED", "THR", "FRI", "SAT", "SUN"];
  String _selectedFrequency = "Weekly";
  String _selectedDay = "MON";

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime(bool isStart) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    color: AppColors.lightWhite,
                    alignment: Alignment.center,
                    height: 60.h,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Image.asset(
                            Images.backArrowImg,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "ABCD Event",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.primaryColorTemp
                                      .withOpacity(0.8)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          Image.asset(Images.calenderImg,
                              height: 60.h, width: 60.w),
                          Positioned(
                              bottom: 0,
                              right: 0,
                              child: Image.asset(Images.editIconImg,
                                  height: 24.h, width: 24.w)),
                        ],
                      ),
                      10.wb,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Appointment or event title",
                                style: TextStyle(
                                    color: const Color(0xFF2B2B2C),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400)),
                            8.hb,
                            TextField(
                              controller: _titleController,
                              style: TextStyle(
                                  color: const Color(0xFF0D1F51),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400),
                              decoration: InputDecoration(
                                  hintText: "Appointment or event title",
                                  hintStyle: TextStyle(
                                      color: const Color(0xFF0D1F51),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                  border: const OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(8)),
                                      borderSide:
                                          BorderSide(color: Color(0xFFC8C8C9))),
                                  enabledBorder: const OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xFFC8C8C9))),
                                  disabledBorder: const OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xFFC8C8C9))),
                                  focusedBorder: const OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xFFC8C8C9))),
                                  filled: true,
                                  fillColor: AppColors.lightWhite),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  8.hb,
                  Text("Appointment or event descriptions",
                      style: TextStyle(
                          color: const Color(0xFF2B2B2C),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400)),
                  8.hb,
                  TextField(
                    controller: _descriptionController,
                    style: TextStyle(
                        color: const Color(0xFF0D1F51),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                        hintText: "Appointment or event descriptions",
                        hintStyle: TextStyle(
                            color: const Color(0xFF0D1F51),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        disabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        filled: true,
                        fillColor: AppColors.lightWhite),
                  ),
                  8.hb,
                  Text("Event Location",
                      style: TextStyle(
                          color: const Color(0xFF2B2B2C),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400)),
                  8.hb,
                  // Event Location
                  TextField(
                    controller: _locationController,
                    style: TextStyle(
                        color: const Color(0xFF0D1F51),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                        hintText: "Event Location",
                        hintStyle: TextStyle(
                            color: const Color(0xFF0D1F51),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400),
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        disabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFC8C8C9))),
                        filled: true,
                        fillColor: AppColors.lightWhite),
                  ),
                  8.hb,
                  Text("Date",
                      style: TextStyle(
                          color: const Color(0xFF2B2B2C),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400)),
                  8.hb,
                  Container(
                    padding: EdgeInsets.all(12.w),
                    height: 55.h,
                    decoration: BoxDecoration(
                      color: AppColors.lightWhite,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: const Color(0xFFC8C8C9)),
                    ),
                    child: Row(
                      children: [
                        Row(
                          children: [
                            Image.asset(Images.navCalendar,
                                height: 24.h, width: 24.w),
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 24.w,
                            )
                          ],
                        ),
                        Text(
                          "${_selectedDate.toLocal()}".split(' ')[0],
                          style: TextStyle(
                              color: const Color(0xFF0D1F51),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  8.hb,
                  // Time Pickers
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Start",
                                style: TextStyle(
                                    color: const Color(0xFF2B2B2C),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400)),
                            8.hb,
                            InkWell(
                              onTap: () => _pickTime(false),
                              child: Container(
                                padding: EdgeInsets.all(12.w),
                                height: 55.h,
                                decoration: BoxDecoration(
                                  color: AppColors.lightWhite,
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                      color: const Color(0xFFC8C8C9)),
                                ),
                                child: Row(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(Images.clockIconImg,
                                            height: 24.h, width: 24.w),
                                      ],
                                    ),
                                    Text(
                                      _startTime.format(context),
                                      style: TextStyle(
                                          color: const Color(0xFF0D1F51),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      13.wb,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("End",
                                style: TextStyle(
                                    color: const Color(0xFF2B2B2C),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400)),
                            8.hb,
                            InkWell(
                              onTap: () => _pickTime(false),
                              child: Container(
                                padding: EdgeInsets.all(12.w),
                                height: 55.h,
                                decoration: BoxDecoration(
                                  color: AppColors.lightWhite,
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                      color: const Color(0xFFC8C8C9)),
                                ),
                                child: Row(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(Images.clockIconImg,
                                            height: 24.h, width: 24.w),
                                      ],
                                    ),
                                    Text(
                                      _startTime.format(context),
                                      style: TextStyle(
                                          color: const Color(0xFF0D1F51),
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  16.hb,

                  // // Repeat Toggle
                  // Row(
                  //   children: [
                  //     Text("Repeat",
                  //         style: TextStyle(
                  //             color: const Color(0xFF2B2B2C),
                  //             fontSize: 12.sp,
                  //             fontWeight: FontWeight.w500)),
                  //     const Spacer(),
                  //     CupertinoSwitch(
                  //       value: _repeatEnabled,
                  //       onChanged: (value) {
                  //         setState(() {
                  //           _repeatEnabled = value;
                  //         });
                  //       },
                  //       activeColor: const Color(0xFFA6C7A0),
                  //       thumbColor: const Color(0xFF0d1f51),
                  //     ),
                  //   ],
                  // ),
                  //
                  // if (_repeatEnabled)
                  //   DropdownButton<String>(
                  //     value: _repeatFrequency,
                  //     items: ["Daily", "Weekly", "Monthly"]
                  //         .map((freq) => DropdownMenuItem(
                  //               value: freq,
                  //               child: Text(freq),
                  //             ))
                  //         .toList(),
                  //     onChanged: (value) {
                  //       setState(() {
                  //         _repeatFrequency = value!;
                  //       });
                  //     },
                  //   ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Repeat",
                              style: TextStyle(
                                  color: const Color(0xFF2B2B2C),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400)),
                          CupertinoSwitch(
                            value: _isRepeatEnabled,
                            onChanged: (value) {
                              setState(() {
                                _isRepeatEnabled = value;
                              });
                            },
                            activeTrackColor: const Color(0xFFA6C7A0),
                            thumbColor: const Color(0xFF0d1f51),
                          ),
                        ],
                      ),
                      12.hb,

                      // Day Selector
                      if (_isRepeatEnabled)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: daysOfWeek.map((day) {
                            bool isSelected = _selectedDay == day;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedDay = day;
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8.h, horizontal: 8.w),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF0D1F51)
                                      : Colors.white,
                                  border: Border.all(
                                      color: AppColors.black.withOpacity(0.1)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  day,
                                  style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      16.hb,

                      // Repeat Frequency Dropdown
                      if (_isRepeatEnabled)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Repeat every?",
                                style: TextStyle(
                                    color: const Color(0xFF2B2B2C),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400)),
                            8.hb,
                            DropdownButtonFormField<String>(
                              value: _selectedFrequency,
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 24.w,
                              ),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12.w, vertical: 8.h),
                              ),
                              items: ["Daily", "Weekly", "Monthly"]
                                  .map((frequency) {
                                return DropdownMenuItem(
                                  value: frequency,
                                  child: Text(frequency,
                                      style: TextStyle(
                                          color: const Color(0xFF2B2B2C),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400)),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  _selectedFrequency = value!;
                                });
                              },
                            ),
                          ],
                        ),

                      16.hb,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Add member",
                              style: TextStyle(
                                  color: const Color(0xFF2B2B2C),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400)),
                          Image.asset(Images.addIconImg,
                              height: 24.h, width: 24.w),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        16.hb,
        const Divider(
          thickness: 1,
        ),
        16.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Expanded(
                  child: AppFilledButton(
                      height: 40.h,
                      onTap: () {},
                      title: "Save Changes",
                      color: const Color(0xFF0D1F51),
                      textSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      textColor: AppColors.white,
                      radius: 8.r)),
              const SizedBox(width: 8),
              Expanded(
                  child: AppOutlinedButton(
                      textSize: 14.sp,
                      height: 35.h,
                      radius: 8.r,
                      color: const Color(0xFFE60105),
                      onTap: () {},
                      title: "Cancel")),
            ],
          ),
        ),
        16.hb,
      ],
    );
  }
}
