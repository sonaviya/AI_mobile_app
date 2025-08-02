import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/calendar/views/widgets/passport_card_widget.dart';

import '../../../../component_library/assets_names/images_names.dart';

class LegalDocList extends StatefulWidget {
  const LegalDocList({super.key});

  @override
  State<LegalDocList> createState() => _LegalDocListState();
}

class _LegalDocListState extends State<LegalDocList> {
  final _options = [
    'Upcoming',
    'Finished',
    'Cancelled',
  ];

  String _selectedOption = 'Upcoming';

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                _options.length,
                (index) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(100.r),
                    onTap: () {
                      setState(() {
                        _selectedOption = _options[index];
                      });
                    },
                    child: Container(
                      height: 35.h,
                      width: 110.w,
                      alignment: Alignment.center,
                      // padding: EdgeInsets.symmetric(
                      //   horizontal: 22.w,
                      //   vertical: 8.h,
                      // ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        color: _selectedOption == _options[index]
                            ? AppColors.textLightBlackColor1
                            : AppColors.primaryColor.withOpacity(0.1),
                      ),
                      child: Text(
                        _options[index],
                        style: TextStyle(
                          color: _selectedOption == _options[index]
                              ? AppColors.white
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
            24.hb,
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: List.generate(
                    10,
                    (index) {
                      return  PassportCardWidget(status: _selectedOption);
                    },
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
