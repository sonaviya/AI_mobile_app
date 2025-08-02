import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/search_bar_widget.dart';

import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';

class DictionaryTranslatorWidget extends ConsumerWidget {
  const DictionaryTranslatorWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      // color: Colors.white,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            // color: Colors.white,
            height: 60.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const BackButtonWidget(),
                Expanded(
                    child: Center(
                  child: Text(
                    "Language",
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColorTemp),
                  ),
                ))
              ],
            ),
          ),
          20.hb,
          SizedBox(
            height: 36.h,
            child: const SearchBarWidget(
              hintText: "Search language here",
              mainAxisAlignment: MainAxisAlignment.start,
            ),
          ),
          20.hb,
          Expanded(
              child: ListView.builder(
            itemCount: 8,
            itemBuilder: (context, index) {
              return Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: SizedBox(
                    height: 50.h,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              Images.englishImg,
                              height: 40.h,
                              width: 40.w,
                            ),
                            12.wb,
                            Text(
                              "Arabic",
                              style: TextStyle(
                                  color: const Color(0xFF0D1F51),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Container(
                          height: 28.h,
                          width: 80.w,
                          decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(8.r),
                              border:
                                  Border.all(color: const Color(0xFF0D1F51))),
                          child: Center(
                            child: Text(
                              "Select",
                              style: TextStyle(
                                color: const Color(0xFF0D1F51),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ));
            },
          ))
        ],
      ),
    );
  }
}
