import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/widget/discription_number_widget.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';
import 'find_food_assistance_search_widget.dart';
import 'find_food_assistance_widget.dart';

class FoodBank extends StatefulWidget {
  const FoodBank({
    super.key,
  });

  @override
  State<FoodBank> createState() => _FoodBankState();
}

class _FoodBankState extends State<FoodBank> {
  bool showSearchFoodBank = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        children: [
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                 Align(
                  alignment: Alignment.topLeft,
                  child:InkWell(onTap: (){
                    Navigator.pop(context);
                  },
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 20.r,
                    ),
                  ),
                ),
                8.hb,
                CircleAvatar(
                  backgroundColor: AppColors.yellow.withOpacity(0.1),
                  radius: 50.r,
                  child: Image.asset(
                    Images.foodBankPng,
                    fit: BoxFit.cover,
                  ),
                ),
                8.hb,
                Text(
                  'Food Bank',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColorTemp,
                  ),
                ),
                16.hb,
                Container( padding: EdgeInsets.all(15.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.healthResourcesTextBg,
                  ),
                  child: Text(
                    'Food banks are there to provide emergency food assistance to those who need it.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColorTemp.withOpacity(0.6),
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                24.hb,
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: HealthOverviewTile(
                description: '',
                title: 'What We Offer?',
                titleBgColor: AppColors.primaryColorTemp.withOpacity(0.1),
                titleTextColor: AppColors.primaryColorTemp,
                customChild: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DiscriptionNumberWidget(
                      imagePath: Images.oneLightBg,
                      title: 'Access to food resources',
                      description:
                          "Information on where food is distributed and how to access it.",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(imagePath: Images.twoLightBg,
                      title: 'Support programs',
                      description:
                          "Details on nutrition and food education programs offered by food banks.",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(
                      imagePath: Images.threeLightBg,
                      title: 'Volunteering',
                      description:
                          "Volunteer opportunities for those who wish to contribute to the distribution of food resources.",
                    ),
                    12.hb,
                    DiscriptionNumberWidget(
                      imagePath: Images.fourLightBg,
                      title: '4. Regional distribution',
                      description:
                          "List of food banks available by region to facilitate access to services.",
                    ),
                    32.hb,
                    // Text(
                    //   'Where to find food assistance?',
                    //   style: TextStyle(
                    //     fontSize: 12.sp,
                    //     fontWeight: FontWeight.w500,
                    //     color: AppColors.primaryColorTemp,
                    //   ),
                    // ),
                    // 10.hb,
                    // Text(
                    //   'Cities',
                    //   style: TextStyle(
                    //     fontSize: 12.sp,
                    //     fontWeight: FontWeight.w500,
                    //     color: AppColors.primaryColorTemp,
                    //   ),
                    // ),
                    // 12.hb,
                    // !showSearchFoodBank?
                    // Row(
                    //   children: [
                    //     Expanded(
                    //       child: CustomTextFormField(
                    //         onTap: () {
                    //           // showModalBottomSheet(
                    //           //   context: context,
                    //           //   scrollControlDisabledMaxHeightRatio: 0.9,
                    //           //   shape: RoundedRectangleBorder(
                    //           //     borderRadius: BorderRadius.only(
                    //           //       topLeft: Radius.circular(16.r),
                    //           //       topRight: Radius.circular(16.r),
                    //           //     ),
                    //           //   ),
                    //           //   builder: (context) {
                    //           //     return const SelectCityWidget();
                    //           //   },
                    //           // );
                    //         },
                    //         readOnly: true,
                    //         keyboardType: TextInputType.text,
                    //         validator: (v) {
                    //           return null;
                    //         },
                    //         fillColor: AppColors.white.withOpacity(0.6),
                    //         enabledBorderColor:
                    //             AppColors.black.withOpacity(0.1),
                    //         focusedBorderColor:
                    //             AppColors.black.withOpacity(0.1),
                    //         radius: 10.r,
                    //         hintText: 'Add your address',
                    //         textAlign: TextAlign.start,
                    //         prefixIcon: Padding(
                    //           padding: EdgeInsets.only(
                    //             left: 12.w,
                    //             top: 16.h,
                    //             bottom: 16.h,
                    //             right: 12.w,
                    //           ),
                    //           child: Image.asset(
                    //             Images.searchIcon,
                    //             height: 12.r,
                    //             width: 12.r,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //     10.wb,
                    //     InkWell(
                    //       onTap: () {
                    //         // showModalBottomSheet(
                    //         //   context: context,
                    //         //   scrollControlDisabledMaxHeightRatio: 0.9,
                    //         //   shape: RoundedRectangleBorder(
                    //         //     borderRadius: BorderRadius.only(
                    //         //       topLeft: Radius.circular(16.r),
                    //         //       topRight: Radius.circular(16.r),
                    //         //     ),
                    //         //   ),
                    //         //   builder: (context) {
                    //         //     return const SelectCityWidget();
                    //         //   },
                    //         // );
                    //         setState(() {
                    //           showSearchFoodBank = !showSearchFoodBank;
                    //         });
                    //
                    //       },
                    //       borderRadius: BorderRadius.circular(10.r),
                    //       child: Container(
                    //         width: 100.w,
                    //         height: 45.h,
                    //         alignment: Alignment.center,
                    //         decoration: BoxDecoration(
                    //           color: AppColors.primaryColorTemp,
                    //           borderRadius: BorderRadius.circular(10.r),
                    //         ),
                    //         child: Text(
                    //           'Search',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             fontWeight: FontWeight.w500,
                    //             color: AppColors.white,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ):Container(),
                    // !showSearchFoodBank?
                    // Column(
                    //   children: [
                    //     12.hb,
                    //     Center(
                    //       child: Image.asset(
                    //         Images.locationIconPng,
                    //         height: 50.h,
                    //         width: 50.w,
                    //       ),
                    //     ),
                    //     12.hb,
                    //     Center(
                    //       child: Text(
                    //         'Please go to search a city first',
                    //         style: TextStyle(
                    //           fontSize: 12.sp,
                    //           fontWeight: FontWeight.w500,
                    //           color: AppColors.primaryColorTemp.withOpacity(0.6),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ):Container(),
                    //
                    // showSearchFoodBank? const FoodBankSearchWidget() :
                    // Container(),
                  ],
                ),
              ),
            ),
          ),

          const Divider(),
          16.hb,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppFilledButton(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                  return  const FindFoodAssistanceSearchWidget();
                }));
              },
              radius: 100.r,
              textSize: 12.sp,
              title: 'Find Food Assistance',
              height: 50.sp,
            ),
          ),
          12.hb,
          MediaQuery.of(context).padding.bottom.hb,
        ],
      ),
    );
  }

}
