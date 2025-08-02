import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/add_new_appointment_widget.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/my_appointments_widget.dart';

class AppointmentsAndEvents extends StatefulWidget {
  const AppointmentsAndEvents({super.key});
  static String route = "AppointmentsAndEvents";

  @override
  State<AppointmentsAndEvents> createState() => _AppointmentsAndEventsState();
}

class _AppointmentsAndEventsState extends State<AppointmentsAndEvents> {
  final _options = [
    'My Appointment List',
    'Add New Appointment',
  ];

  String _selectedOption = 'My Appointment List';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: Column(
        children: [
          24.hb,
          MediaQuery.of(context).padding.top.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const BackButtonWidget(),
                Text(
                  "Appointments and Events",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                28.wb,
              ],
            ),
          ),
          24.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Container(
              height: 45.h,
              padding: EdgeInsets.symmetric(
                horizontal: 5.w,
                vertical: 5.h,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: AppColors.backGroundWhiteShaded1,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  _options.length,
                  (index) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedOption = _options[index];
                        });
                      },
                      child: Container(
                        width: 160.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: _selectedOption == _options[index]
                              ? AppColors.white
                              : Colors.transparent,
                        ),
                        child: Text(
                          _options[index],
                          style: TextStyle(
                            color: _selectedOption == _options[index]
                                ? AppColors.textLightBlackColor
                                : AppColors.textLightBlackColor.withOpacity(0.6),
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          20.hb,
          if (_selectedOption == 'Add New Appointment')
            const AddNewAppointmentWidget()
          else
            const MyAppointmentsWidget(),
        ],
      ),
    );
  }
}
