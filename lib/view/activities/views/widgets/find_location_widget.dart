import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'city_location_item_widget.dart';

class FindLocationWidget extends StatefulWidget {
  static String route = "FindLocationWidget";
  const FindLocationWidget({super.key});

  @override
  State<FindLocationWidget> createState() => _FindLocationWidgetState();
}

class _FindLocationWidgetState extends State<FindLocationWidget> {



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding:  EdgeInsets.symmetric( vertical: 14.h,horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBarWithArrowIconNew(
              title: 'Find Location',


            ),
            20.hb,
            SizedBox(
              height: 48.h,
              child: TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(
                      color: AppColors.jobSearchTextColor,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(
                      color: AppColors.jobSearchTextColor,
                      width: 1,
                    ),
                  ),
                  hintText: 'Search City',
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(13.w),
                    child: Container(
                      height: 16.h,
                      width: 16.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            Images.searchPng,
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            20.hb,
            ListView(
              shrinkWrap: true, // Constrains height
              physics: const NeverScrollableScrollPhysics(), // Prevents nested scrolling
              children: [
                CityLocationItemWidget(
                  descriptionImageUrl: Images.sixDoatImage,
                  imageUrl: Images.quebecCity,
                  cityName: "Quebec City",
                  transportation: "10 Transportations Available",
                ),
                const SizedBox(height: 16),
                 CityLocationItemWidget(
                   descriptionImageUrl: Images.sixDoatImage,
                  imageUrl: Images.montrealCity,
                  cityName: "Montreal City",
                  transportation: "12 Transportations Available",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
