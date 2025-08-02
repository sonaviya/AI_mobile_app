import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';

import '../../../../../providers/community_filter_provider/community_filter_provider.dart';



class CommunityFilterWidget extends ConsumerWidget {
  const CommunityFilterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDropdownOpen = ref.watch(isDropdownOpenProvider);
    final isDropdownOpen1 = ref.watch(isDropdownOpenProvider1);
    final isDropdownOpen2 = ref.watch(isDropdownOpenProvider2);
    final isDropdownOpen3 = ref.watch(isDropdownOpenProvider3);
    final filteredServices = ref.watch(filteredServicesProvider);
    final selectedServices = ref.watch(selectedServicesProvider);
    final filteredRegions = ref.watch(filteredRegionsProvider);
    final selectedRegions = ref.watch(selectedRegionsProvider);
    final filteredCities = ref.watch(filteredCitiesProvider);
    final selectedCities = ref.watch(selectedCitiesProvider);
    final filteredLanguage = ref.watch(filteredLanguagesProvider);
    final selectedLanguage = ref.watch(selectedLanguagesProvider);
    return Column(
      children: [
        20.hb,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             InkWell(onTap: (){
                Navigator.pop(context);
             },
               child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20.r,
                           ),
             ),
            Text(
              'Find community support',
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.primaryColorTemp,
                fontWeight: FontWeight.w600,
              ),
            ),
            28.wb,
          ],
        ),
        20.hb,
        Expanded(
            child: SingleChildScrollView(
                child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Services',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              5.hb,
              InkWell(
                onTap: () => ref.read(isDropdownOpenProvider.notifier).state =
                    !isDropdownOpen,
                child: Container(
                  height: 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: const Color(0xFFF9F9F9),
                      border: Border.all(color: const Color(0xFFC8C8C9))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select services here",
                        style: TextStyle(
                          color:AppColors.jobNavTextColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      Icon(
                        isDropdownOpen
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),
                ),
              ),
              if (isDropdownOpen)
                Container(
                    margin: EdgeInsets.only(top: 8.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: const Color(0xFFC8C8C9))),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 45.h,
                            child: TextField(
                              onChanged: (query) => ref
                                  .read(searchQueryProvider.notifier)
                                  .state = query,
                              decoration: InputDecoration(
                                prefixIcon: Image.asset(Images.searchIconPng),
                                hintText: "Search job here...",
                                hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.primaryColorTemp
                                        .withOpacity(0.6),
                                    fontWeight: FontWeight.w400),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 250.0,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: filteredServices.length,
                              itemBuilder: (context, index) {
                                final service = filteredServices[index];
                                return CheckboxListTile(
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  value: selectedServices.contains(service),
                                  onChanged: (_) {
                                    ref
                                        .read(selectedServicesProvider.notifier)
                                        .toggleSelection(service);
                                  },
                                  title: Text(
                                    service,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp,
                                        color: AppColors.primaryColorTemp
                                            .withOpacity(0.6)),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )),
              const SizedBox(height: 16),
              Text(
                'Regions',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.black  ,
                  fontWeight: FontWeight.w500,
                ),
              ),
              5.hb,
              InkWell(
                onTap: () => ref.read(isDropdownOpenProvider1.notifier).state =
                    !isDropdownOpen1,
                child: Container(
                  height: 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: const Color(0xFFF9F9F9),
                      border: Border.all(color: const Color(0xFFC8C8C9))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select regions here",
                        style: TextStyle(
                          color: AppColors.jobNavTextColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      Icon(
                        isDropdownOpen1
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),
                ),
              ),
              if (isDropdownOpen1)
                Container(
                    margin: EdgeInsets.only(top: 8.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: const Color(0xFFC8C8C9))),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 45.h,
                            child: TextField(
                              onChanged: (query) => ref
                                  .read(searchQueryProvider.notifier)
                                  .state = query,
                              decoration: InputDecoration(
                                prefixIcon: Image.asset(Images.searchIconPng),
                                hintText: "Find services here...",
                                hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.primaryColorTemp
                                        .withOpacity(0.6),
                                    fontWeight: FontWeight.w400),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 250.0,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: filteredRegions.length,
                              itemBuilder: (context, index) {
                                final regions = filteredRegions[index];
                                return CheckboxListTile(
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  value: selectedRegions.contains(regions),
                                  onChanged: (_) {
                                    ref
                                        .read(selectedRegionsProvider.notifier)
                                        .toggleSelection(regions);
                                  },
                                  title: Text(
                                    regions,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp,
                                        color: AppColors.primaryColorTemp
                                            .withOpacity(0.6)),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )),
              const SizedBox(height: 16),
              Text(
                'Cities',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              5.hb,
              InkWell(
                onTap: () => ref.read(isDropdownOpenProvider2.notifier).state =
                    !isDropdownOpen2,
                child: Container(
                  height: 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: const Color(0xFFF9F9F9),
                      border: Border.all(color: const Color(0xFFC8C8C9))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select Cities here",
                        style: TextStyle(
                          color: const Color(0xFF717273),
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                        ),
                      ),
                      Icon(
                        isDropdownOpen2
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),
                ),
              ),
              if (isDropdownOpen2)
                Container(
                    margin: EdgeInsets.only(top: 8.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: const Color(0xFFC8C8C9))),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 45.h,
                            child: TextField(
                              onChanged: (query) => ref
                                  .read(searchQueryProvider.notifier)
                                  .state = query,
                              decoration: InputDecoration(
                                prefixIcon: Image.asset(Images.searchIconPng),
                                hintText: "Find services here...",
                                hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.primaryColorTemp
                                        .withOpacity(0.6),
                                    fontWeight: FontWeight.w400),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 250.0,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: filteredCities.length,
                              itemBuilder: (context, index) {
                                final cities = filteredCities[index];
                                return CheckboxListTile(
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  value: selectedCities.contains(cities),
                                  onChanged: (_) {
                                    ref
                                        .read(selectedCitiesProvider.notifier)
                                        .toggleSelection(cities);
                                  },
                                  title: Text(
                                    cities,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp,
                                        color: AppColors.primaryColorTemp
                                            .withOpacity(0.6)),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )),
              const SizedBox(height: 16),
              Text(
                'Languages',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              5.hb,
              InkWell(
                onTap: () => ref.read(isDropdownOpenProvider3.notifier).state =
                    !isDropdownOpen3,
                child: Container(
                  height: 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: const Color(0xFFF9F9F9),
                      border: Border.all(color: const Color(0xFFC8C8C9))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select Languages here",
                        style: TextStyle(
                          color: AppColors.jobNavTextColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                        ),
                      ),
                      Icon(
                        isDropdownOpen3
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),
                ),
              ),
              if (isDropdownOpen3)
                Container(
                    margin: EdgeInsets.only(top: 8.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: const Color(0xFFC8C8C9))),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 45.h,
                            child: TextField(
                              onChanged: (query) => ref
                                  .read(searchQueryProvider.notifier)
                                  .state = query,
                              decoration: InputDecoration(
                                prefixIcon: Image.asset(Images.searchIconPng),
                                hintText: "Find services here...",
                                hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.primaryColorTemp
                                        .withOpacity(0.6),
                                    fontWeight: FontWeight.w400),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0XFFC8C8C9)),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 8.0.h),
                          SizedBox(
                            height: 250.0,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: filteredLanguage.length,
                              itemBuilder: (context, index) {
                                final language = filteredLanguage[index];
                                return CheckboxListTile(
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  value: selectedLanguage.contains(language),
                                  onChanged: (_) {
                                    ref
                                        .read(selectedLanguagesProvider.notifier)
                                        .toggleSelection(language);
                                  },
                                  title: Text(
                                    language,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp,
                                        color: AppColors.primaryColorTemp
                                            .withOpacity(0.6)),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )),
            ],
          ),
        ))),
        const Divider(),
        16.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              Expanded(
                child: AppOutlinedButton(

                  height: 50.h,
                  color: AppColors.primaryColor,
                  radius: 100.r,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  title: 'Clear all filters',
                  textSize: 12.sp,
                ),
              ),10.wb,
              Expanded(
                child: AppFilledButton(

                  height: 50.h,
                  radius: 100.r,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  title: 'Apply filters (${selectedServices.length})',
                  textSize: 12.sp,
                ),
              ),


            ],
          ),
        ),
        16.hb,
      ],
    );
  }
}
