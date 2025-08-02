import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/enums/dashboard_option.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/news_screen.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/dashboard_option_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/growth_poles_list.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/job_offers_list.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/to_do_list.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/update_news_list.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static String route = "Dashboard";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.lightWhite,
            automaticallyImplyLeading: false,
            expandedHeight: 190.w,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              background: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Images.homeHeaderBg),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),

                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 40.0.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        25.hb,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Hello, John! 👋',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.yellow,
                                )),
                            Image.asset(
                              Images.strideLogo,
                              height: 31.h,
                              width: 50.w,
                            ),
                          ],
                        ),
                        4.hb,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Quebec, Canada',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: AppColors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            10.6.wb,
                            SvgPicture.asset(
                              Images.location,
                              colorFilter: ColorFilter.mode(
                                  AppColors.white, BlendMode.srcIn),
                              height: 16.r,
                            )
                          ],
                        ),
                        24.hb,
                        SizedBox(
                          height: 36.h,
                          child: CustomTextFormField(
                            keyboardType: TextInputType.text,
                            fillColor: AppColors.white,
                            radius: 100.r,
                            prefixIcon: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '⌕  ',
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: const Color(0xff090C22)
                                          .withOpacity(0.4),
                                    ),
                                  ),
                                  Text(
                                    'What are you looking for?',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: const Color(0xff090C22)
                                          .withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            validator: (v) {
                              return null;
                            },
                          ),
                        ),
                        23.hb,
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
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
              child: SizedBox(
                height: 110.w,
                child: ListView.builder(
                  itemCount: DashboardOption.values.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: DashboardOptionCard(
                      option: DashboardOption.values[index],
                    )/*.animate().fade(duration: 500.ms).slide()*/,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Divider(
                color: AppColors.textLightBlackColor1.withOpacity(0.6),
                thickness: 0.1),
          ),
          SliverToBoxAdapter(
            child: 15.hb,
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 9.w),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Job offers of the week',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textLightBlackColor1
                                .withOpacity(0.8),
                          ),
                        ),
                        Text(
                          "View all",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textLightBlackColor
                                .withOpacity(0.3),
                          ),
                        )
                      ],
                    ),
                  ),
                  14.hb,
                  const JobOffersList()
                      // .animate()
                      // .fade(duration: 500.ms)
                      // .slide(),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: 15.hb,
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 9.w),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  12.hb,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Updated News',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textLightBlackColor1
                                .withOpacity(0.8),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                              builder: (context) {
                                return NewsScreen();
                              },
                            ));
                          },
                          child: Text(
                            "View all",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textLightBlackColor
                                  .withOpacity(0.3),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  14.hb,
                  const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: UpdateNewsList()
                        /*.animate()
                        .fade(duration: 500.ms)
                        .slide()*/,
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: 15.hb,
          ),
          SliverToBoxAdapter(
            child: Divider(
                color: AppColors.textLightBlackColor1.withOpacity(0.6),
                thickness: 0.1),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 9.w),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Growth poles',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textLightBlackColor1
                                .withOpacity(0.8),
                          ),
                        ),
                        Text(
                          "View all",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textLightBlackColor
                                .withOpacity(0.3),
                          ),
                        )
                      ],
                    ),
                  ),
                  14.hb,
                  const GrowthPolesList()
                      /*.animate()
                      .fade(duration: 500.ms)
                      .slide()*/,
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: 15.hb,
          ),
          SliverToBoxAdapter(
            child: Divider(
                color: AppColors.textLightBlackColor1.withOpacity(0.6),
                thickness: 0.1),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 9.w),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'To do list',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textLightBlackColor1
                                .withOpacity(0.8),
                          ),
                        ),
                        Text(
                          "View all",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textLightBlackColor
                                .withOpacity(0.3),
                          ),
                        )
                      ],
                    ),
                  ),
                  14.hb,
                  const ToDoList()
                      // .animate().fade(duration: 500.ms).slide(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
