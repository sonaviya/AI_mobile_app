import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';

class FiltersWidget extends StatefulWidget {
  static String route = "FiltersWidget";

  const FiltersWidget({super.key});

  @override
  State<FiltersWidget> createState() => _FiltersWidgetState();
}

class _FiltersWidgetState extends State<FiltersWidget> {
  final categories = [
    'Music',
    'Business',
    'Food & Drink',
    'Community',
    'Art',
    'Films & Media',
    'Sport & Fitness',
    'Health',
  ];

  List<String> selectedCategories = [];

  final eventTypes = [
    'Conference',
    'Exposition',
    'Seminaire',
    'Convention',
    'Festival',
    'Spectacle',
    'Projection',
    'Gala',
  ];

  List<String> selectedEventTypes = [];

  final languages = [
    'English',
    'German',
    'French',
    'Spanish',
    'Arabian',
    'Dutch',
    'Italian',
    'Chinese',
  ];

  List<String> selectedLanguages = [];
  bool showAllCategories = false;
  bool showAllLanguages = false;
  bool showAllEventTypes = false;
  bool isFree = false;

  String sortBy = 'Relevance';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding:  EdgeInsets.symmetric( vertical: 14.h,),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            19.hb,
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     const BackButtonWidget(),
            //     Text(
            //       'Filters',
            //       style: TextStyle(
            //         fontSize: 14.sp,
            //         color: AppColors.textLightBlackColor.withOpacity(0.8),
            //         fontWeight: FontWeight.w600,
            //       ),
            //     ),
            //     28.wb,
            //   ],
            // ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 14.w,),
              child: const AppBarWithArrowIconNew(
                title: 'Filters',


              ),
            ),
            20.hb,
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  16.hb,
                  Wrap(
                    children: [
                      Wrap(
                        spacing: 8.w,
                        runSpacing: 8.h,
                        children: List.generate(
                          showAllCategories ? categories.length : 4,
                              (index) {
                            final isSelected =
                            selectedCategories.contains(categories[index]);
                            return InkWell(
                              borderRadius: BorderRadius.circular(100.r),
                              onTap: () {
                                setState(() {
                                  selectedCategories.add(categories[index]);
                                });
                              },
                              child: Container(
                                height: 51.h,
                                width: 95.w,

                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : AppColors.black.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(100.r),
                                ),
                                child: Center(
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    categories[index],
                                    style: TextStyle(
                                      color: isSelected
                                          ? AppColors.white
                                          : AppColors.jobSearchTextColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                    ],
                  ),
                  SizedBox(height: 8.h),
                  if (!showAllCategories)
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAllCategories = true;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        width: 95.w,

                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(100.r),),
                        child: Center(
                          child: Text(
                            'See More..',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (showAllCategories)
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAllCategories = false;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        width: 95.w,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(100.r),),
                        child: Center(
                          child: Text(
                            'See less..',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // [Event Types]
                  24.hb,
                  Text(
                    "Event Types",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  16.hb,
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: List.generate(
                      eventTypes.length,
                      (index) {
                        final isSelected =
                            selectedEventTypes.contains(eventTypes[index]);
                        return InkWell(
                          borderRadius: BorderRadius.circular(100.r),
                          onTap: () {
                            setState(() {
                              selectedEventTypes.add(eventTypes[index]);
                            });
                          },
                          child: Container(
                            height: 51.h,
                            width: 95.w,

                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : AppColors.black.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Center(
                              child: Text(
                                textAlign: TextAlign.center,
                                eventTypes[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.jobSearchTextColor,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 8.h),
                  if (!showAllEventTypes)
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAllEventTypes = true;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        width: 95.w,

                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(100.r),),
                        child: Center(
                          child: Text(
                            'See More..',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (showAllEventTypes)
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAllEventTypes = false;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        width: 95.w,

                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(100.r),),
                        child: Center(
                          child: Text(
                            'See less..',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ),

                  24.hb,
                  Text(
                    "Languages",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  16.hb,
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: List.generate(
                      languages.length,
                      (index) {
                        final isSelected =
                            selectedLanguages.contains(languages[index]);
                        return InkWell(
                          borderRadius: BorderRadius.circular(100.r),
                          onTap: () {
                            setState(() {
                              selectedLanguages.add(languages[index]);
                            });
                          },
                          child: Container(
                            height: 51.h,
                            width: 95.w,

                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : AppColors.black.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Center(
                              child: Text(
                                textAlign: TextAlign.center,
                                languages[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.jobSearchTextColor,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 8.h),
                  if (!showAllLanguages)
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAllLanguages = true;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        width: 95.w,

                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(100.r),),
                        child: Center(
                          child: Text(
                            'See More..',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (showAllLanguages)
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAllLanguages = false;
                        });
                      },
                      child: Container(
                        height: 51.h,
                        width: 95.w,

                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(100.r),),
                        child: Center(
                          child: Text(
                            'See less..',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // [Price]
                  16.hb,
                  Text(
                    "Price",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  12.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Only Free Events",
                        style: TextStyle(
                          color: AppColors.jobNavTextColor,
                          fontSize: 14.sp,
                        ),
                      ),
                      Container(
                        height: 24.h,
                        width: 50.w,
                        padding: EdgeInsets.all(3.w), // Add padding inside the border
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.lightBlackColor1, width: 2), // Border color & width
                          borderRadius: BorderRadius.circular(100), // Match the switch’s round edges
                        ),
                        child: Switch(
                          value: isFree,
                          activeColor: AppColors.textLightBlackColor,
                          inactiveThumbColor: AppColors.lightBlackColor1,
                          trackColor: WidgetStateProperty.all(Colors.transparent),
                          onChanged: (v) {
                            setState(() {
                              isFree = v;
                            });
                          },
                        ),
                      ),

                    ],
                  ),
                  16.hb,

                  Text(
                    "Sort By",
                    style: TextStyle(
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  16.hb,

                  Container(
                    width: 343.w,
                    height: 37.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F2),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(100.r),
                          onTap: () {
                            setState(() {
                              sortBy = 'Relevance';
                            });
                          },
                          child: Container(
                            width: 159.w,
                            height: 29.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: sortBy == 'Relevance'
                                  ? AppColors.white
                                  : const Color(0xFFF2F2F2),
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              'Spanish',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textLightBlackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(100.r),
                          onTap: () {
                            setState(() {
                              sortBy = 'Date';
                            });
                          },
                          child: Container(
                            width: 159.w,
                            height: 29.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: sortBy == 'Date'
                                  ? AppColors.white
                                  : const Color(0xFFF2F2F2),
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              'Spanish',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textLightBlackColor  .withOpacity(0.6),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            8.hb,
            const Divider(),
            8.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                AppOutlinedButton(
                  textSize: 14.sp,
                  onTap: () {},

                  title: 'Clear all filters',
                  radius: 100.r,
                  width: 168.w,
                  height: 53.h,
                ),
                AppFilledButton(
                  textSize: 14.sp,
                  onTap: () {

                  },
                  title: 'Apply Filters(0)',
                  radius: 100.r,
                  width: 168.w,
                  height: 53.h,
                ),

              ],
            ),
            8.hb
          ],
        ),
      ),
    );
  }
}
