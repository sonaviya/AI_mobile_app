import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/climate_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/packing_list_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/recommended_activities_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/seasonal_data_model.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';

class ClimateDetailsView extends ConsumerStatefulWidget {
  const ClimateDetailsView({super.key});

  static String route = 'ClimateDetailsView';

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClimateDetailsViewState();
}

class _ClimateDetailsViewState extends ConsumerState<ClimateDetailsView> {
  bool collapsed = false;
  String selectedOption = 'Seasonal Description';

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final climate = args?['climate'] as ClimateData;
    final seasonalData = args?['seasonal_data'] != null
        ? args!['seasonal_data'] as SeasonalDataModel
        : null;
    final packingData = args?['packing_data'] as PackingListModel;
    final recommendedActivitiesData =
        args?['recommended_activitiesData'] as RecommendedActivitiesModel;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 180.w,
              leadingWidth: 38.w,
              pinned: true,
              floating: false,
              backgroundColor:
                  !collapsed ? AppColors.lightWhite : AppColors.primaryColor,
              leading: Padding(
                padding: EdgeInsets.only(left: 12.w),
                child: const BackButtonWidget(),
              ),
              flexibleSpace: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  var top = constraints.biggest.height;
                  bool isCollapsed = top <= kToolbarHeight + 40;

                  scheduleMicrotask(() {
                    setState(() {
                      collapsed = isCollapsed;
                    });
                  });

                  return FlexibleSpaceBar(
                    titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.w),
                    centerTitle: isCollapsed,
                    title: AnimatedOpacity(
                      opacity: isCollapsed ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        'Quebec\'s ${climate.title} Time',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    background: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                            height: 180.w,
                            width: double.infinity,
                            child: Image.asset(
                              Images.homeHeaderBg,
                              fit: BoxFit.fill,
                            )),
                        Positioned(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                climate.title!,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              // Image.network(climate.imagePath!,
                              //     height: 50.r, width: 60.r),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: 30.h,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(25.r),
                                topRight: Radius.circular(25.r),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 16.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BuildOption(
                          text: 'Seasonal\nDescription',
                          icon: Images.seasonalDesPng,
                          isSelected: selectedOption == 'Seasonal Description',
                          onTap: () {
                            setState(() {
                              selectedOption = 'Seasonal Description';
                            });
                          },
                        ),
                        BuildOption(
                          text: 'Practical\nAdvice',
                          icon: Images.practicalAdvicePng,
                          isSelected: selectedOption == 'Practical Advice',
                          onTap: () {
                            setState(() {
                              selectedOption = 'Practical Advice';
                            });
                          },
                        ),
                        BuildOption(
                          text: 'Recommended\nActivities',
                          icon: Images.recommendedActivitiesPng,
                          isSelected:
                              selectedOption == 'Recommended Activities',
                          onTap: () {
                            setState(() {
                              selectedOption = 'Recommended Activities';
                            });
                          },
                        ),
                      ],
                    ),
                    16.hb,
                    if (selectedOption == 'Seasonal Description')
                      _buildSeasonalDesWidget(
                          seasonalData ?? SeasonalDataModel())
                    else if (selectedOption == 'Practical Advice')
                      _buildPracticalAdviceWidget(packingData, climate)
                    else
                      _buildRecommendedActivitiesWidget(
                          recommendedActivitiesData, climate)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeasonalDesWidget(SeasonalDataModel seasonalData) {
    return seasonalData.data != null
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Quebec ${seasonalData.data!.title} Time',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textLightBlackColor,
                  letterSpacing: 0.2,
                ),
              ),
              16.hb,
              Row(
                children: [
                  Image.asset(
                    Images.timerPng,
                    height: 12.r,
                    width: 12.r,
                  ),
                  4.wb,
                  Text(
                    '${seasonalData.data!.durationTo!} - ${seasonalData.data!.durationFrom!}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textLightBlackColor,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
              16.hb,
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  gradient: const RadialGradient(
                    colors: [
                      Color(0x0D1F5108),
                      Color(0x0D1F5108),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.black.withOpacity(0.1),
                  ),
                ),
                child: Html(
                  data: seasonalData.data!.description!,
                  style: {
                    // Customize the style for specific HTML tags if needed
                    "p": Style(
                      fontSize: FontSize(12.sp),
                      fontWeight: FontWeight.w300,
                      color: AppColors.textLightBlackColor,
                    ),
                  },
                ),
              ),
            ],
          )
        : Column(
            children: [
              50.hb,
              const Center(child: Text("No Data Found!!")),
            ],
          );
  }
  Widget _buildPracticalAdviceWidget(
      PackingListModel packingData, ClimateData climate) {
    return packingData.data != null
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Quebec's ${climate.title} Packing List",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textLightBlackColor,
                  letterSpacing: 0.2,
                ),
              ),
              16.hb,
              Column(
                children: packingData.data!.isNotEmpty
                    ? List.generate(packingData.data!.length, (index) {
                        final item = packingData.data![index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: ExpansionTile(
                            trailing: Icon(Icons.arrow_forward_ios,
                                size: 16.r,
                                color: AppColors.textLightBlackColor),
                            collapsedIconColor: AppColors.textLightBlackColor,
                            tilePadding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 8.h,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            collapsedShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            collapsedBackgroundColor: AppColors.white,
                            backgroundColor: AppColors.white,
                            leading: Container(
                              height: 50.r,
                              width: 50.r,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50.r),
                                border: Border.all(
                                  color: AppColors.lightWhite.withOpacity(0.3),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50.r),
                                child: CachedNetworkImage(
                                  imageUrl: item.imagePath!,
                                  fit: BoxFit.cover,
                                  progressIndicatorBuilder:
                                      (context, url, progress) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey.shade100,
                                      highlightColor: Colors.grey.shade300,
                                      child: Container(
                                        height: 82.h,
                                        width: 105.w,
                                        color: AppColors.darkGrey,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            title: Text(
                              item.title!,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.textLightBlackColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            childrenPadding:
                                EdgeInsets.symmetric(horizontal: 12.w),
                            children: [
                              Html(
                                data: item.description!,
                                style: {
                                  // Customize the style for specific HTML tags if needed
                                  "p": Style(
                                    fontSize: FontSize(12.sp),
                                    fontWeight: FontWeight.w300,
                                    color: AppColors.textLightBlackColor,
                                  ),
                                },
                              ),
                            ],
                          ),
                        );
                      })
                    : [
                        SizedBox(height: 50.h),
                        const Center(
                          child: Text("Your List is Empty!!"),
                        ),
                      ],
              ),
            ],
          )
        : Column(
            children: [
              50.hb,
              const Center(child: Text("No Data Found!!")),
            ],
          );
  }

  Widget _buildRecommendedActivitiesWidget(
      RecommendedActivitiesModel recommendedActivitiesData,
      ClimateData climate) {
    return recommendedActivitiesData.data != null
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Quebec's ${climate.title} Recommended Activities",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                  letterSpacing: 0.2,
                ),
              ),
              16.hb,
              Column(
                children: recommendedActivitiesData.data!.isNotEmpty
                    ? List.generate(recommendedActivitiesData.data!.length,
                        (index) {
                        final item = recommendedActivitiesData.data![index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: ExpansionTile(
                            trailing: Icon(Icons.arrow_forward_ios,
                                size: 16.r,
                                color: AppColors.textLightBlackColor),
                            collapsedIconColor: AppColors.textLightBlackColor,
                            tilePadding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 8.h,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            collapsedShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            collapsedBackgroundColor: AppColors.white,
                            backgroundColor: AppColors.white,
                            leading: Container(
                              height: 50.r,
                              width: 50.r,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: AppColors.lightWhite.withOpacity(0.3),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50.r),
                                child: CachedNetworkImage(
                                  imageUrl: item.imagePath!,
                                  fit: BoxFit.cover,
                                  progressIndicatorBuilder:
                                      (context, url, progress) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey.shade100,
                                      highlightColor: Colors.grey.shade300,
                                      child: Container(
                                        height: 82.h,
                                        width: 105.w,
                                        color: AppColors.darkGrey,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            title: Text(
                              item.title!,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            childrenPadding:
                                EdgeInsets.symmetric(horizontal: 12.w),
                            children: [
                              Html(
                                data: item.description!,
                                style: {
                                  // Customize the style for specific HTML tags if needed
                                  "p": Style(
                                    fontSize: FontSize(12.sp),
                                    fontWeight: FontWeight.w300,
                                    color: AppColors.textLightBlackColor,
                                  ),
                                },
                              ),
                            ],
                          ),
                        );
                      })
                    : [
                        SizedBox(height: 50.h),
                        const Center(
                          child: Text("Your List is Empty!!"),
                        ),
                      ],
              ),
            ],
          )
        : Column(
            children: [
              50.hb,
              const Center(child: Text("No Data Found!!")),
            ],
          );
  }
}

class BuildOption extends StatelessWidget {
  const BuildOption({
    required this.text,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String text;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(14.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100.r),
              color: isSelected
                  ? AppColors.navyBlue.withOpacity(.21)
                  : Colors.transparent,
              border: Border.all(
                color: AppColors.black.withOpacity(0.1),
              ),
            ),
            child: Image.asset(
              icon,
              height: 24.r,
              width: 24.r,
            ),
          ),
          6.hb,
          SizedBox(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12.sp,
                color: isSelected
                    ? AppColors.textLightBlackColor
                    : AppColors.textLightBlackColor.withOpacity(0.6),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
    );
  }
}
