import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/news_detail_screen.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/news_filter_widget.dart';
import 'package:ir_mobile_app/view/home/home_screen.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/search_bar_widget.dart';

import '../../component_library/assets_names/images_names.dart';
import '../../component_library/colors/app_colors.dart';
import '../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';

class NewsScreen extends StatefulWidget {
  @override
  _NewsScreenState createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  String selectedCategory =
      'Immigration'; // Track the currently selected category

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            // Navigator.push(context, MaterialPageRoute(builder: (context) {
            //   return HomeScreen();
            // },));
          },
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.black,
            size: 14.w,
          ),
        ),
        title: CustomText(
          title: 'News',
          fontWeight: FontWeight.w700,
          textColor: AppColors.black,
          fontSize: 16.sp,
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20.h,
              ),
              // Search Bar
              Container(
                height: 32.h,
                margin: EdgeInsets.only(left: 47.w, right: 32.w),
                child: CustomTextFormField(
                  keyboardType: TextInputType.text,
                  validator: (v) {
                    return null;
                  },
                  fillColor: AppColors.white.withOpacity(0.6),
                  enabledBorderColor: AppColors.black.withOpacity(0.2),
                  radius: 100.r,
                  contentPadding: EdgeInsets.only(bottom: 42.h),
                  prefixIcon: Center(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Dogecoin to the Moon...",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color:
                                  AppColors.textLightBlackColor.withOpacity(0.4),
                            ),
                          ),
                          8.wb,
                          Image.asset(
                            Images.searchIconImg,
                            height: 15.h,
                            width: 15.w,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              30.hb,
              Text(
                'Latest News',
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black),
              ),
              // Carousel Slider
              CarouselSlider(
                options: CarouselOptions(
                  height: 240.h,
                  viewportFraction: 0.9,
                ),
                items: [1, 2, 3, 4, 5].map(
                  (i) {
                    return Builder(
                      builder: (BuildContext context) {
                        return InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(
                                builder: (context) {
                                  return const NewsDetailScreen();
                                },
                              ));
                            },
                            child: _newsCard(title: "", author: "", date: ""));
                      },
                    );
                  },
                ).toList(),
              ),
              // Categories
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(16)),
                        ),
                        isScrollControlled: true,
                        builder: (context) {
                          return const NewsFilterWidget();
                        },
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D1F51),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.0.w, vertical: 6.h),
                        child: Row(
                          children: [
                            Icon(
                              Icons.filter_alt_outlined,
                              size: 16.w,
                              color: Colors.white,
                            ),
                            2.wb,
                            CustomText(
                              title: "Filter",
                              fontWeight: FontWeight.w400,
                              textColor: AppColors.white,
                              fontSize: 12.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  5.wb,
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _categoryChip('Immigration'),
                          _categoryChip('Politics'),
                          _categoryChip('Finance'),
                          _categoryChip('Education'),
                          _categoryChip('Science'),
                          _categoryChip('Weather'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              30.hb,
              ListView.builder(
                shrinkWrap: true,
                itemCount: imageList.length,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    height: 130.h,
                    width: 345.w,
                    margin: EdgeInsets.all(5.w),
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        image: DecorationImage(
                          image: AssetImage(imageList[index]),
                        )),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          title:
                              "5 things to know about the 'conundrum' of lupus",
                          fontWeight: FontWeight.w600,
                          textColor: AppColors.white,
                          fontSize: 14.sp,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              title: 'Matt Villano',
                              fontWeight: FontWeight.w600,
                              textColor: AppColors.white,
                              fontSize: 12.sp,
                            ),
                            CustomText(
                              title: 'Sunday, 9 May 2021',
                              fontWeight: FontWeight.w600,
                              textColor: AppColors.white,
                              fontSize: 12.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryChip(String label) {
    final bool isSelected = label == selectedCategory;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = label; // Update the selected category
        });
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Chip(
          label: Text(
            label,
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
          ),
          backgroundColor: isSelected ? const Color(0xFF0D1F51) : Colors.white,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF0D1F51),
          ),
        ),
      ),
    );
  }

  Widget _newsCard(
      {required String title, required String author, required String date}) {
    return Container(
      height: 240.h,
      width: 345.w,
      margin: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(
          image: AssetImage(Images.newsImg),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            30.hb,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title: 'by Ryan Browne',
                  fontWeight: FontWeight.w900,
                  textColor: AppColors.white,
                  fontSize: 10.sp,
                ),
                CustomText(
                  title:
                      'Crypto investors should be prepared to lose all their money, BOE governor says',
                  fontWeight: FontWeight.w600,
                  textColor: AppColors.white,
                  fontSize: 16.sp,
                ),
              ],
            ),
            CustomText(
              title:
                  '“I’m going to say this very bluntly again,” he added. “Buy them only if you’re prepared to lose all your money.”',
              fontWeight: FontWeight.w400,
              textColor: AppColors.white,
              fontSize: 10.sp,
            ),
          ],
        ),
      ),
    );
  }

  List imageList = [
    Images.news1Img,
    Images.news4Img,
  ];
}
