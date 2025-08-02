import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_festivals/widgets/festival_card.dart';
import '../../../../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import '../../../../../providers/quebec_information/culture/quebec_festivals_list_provider/quebec_festivals_list_provider.dart';

class QuebecFestivalsView extends ConsumerStatefulWidget {
  const QuebecFestivalsView({super.key});

  static String route = "QuebecFestivalsView";

  @override
  ConsumerState<QuebecFestivalsView> createState() =>
      _QuebecFestivalsViewState();
}

class _QuebecFestivalsViewState extends ConsumerState<QuebecFestivalsView> {
  bool collapsed = false;

  @override
  Widget build(BuildContext context) {
    final festivals = ref.watch(quebecFestivalsListProvider);

    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.textLightBlackColor1,
            automaticallyImplyLeading: false,
            expandedHeight: 200.w,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    height: 190.w,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      // borderRadius: BorderRadius.circular(32.r),
                      image: DecorationImage(
                        image: AssetImage(Images.homeHeaderBg),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Quebec festivals',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  4.hb,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Discover Quebec information',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      24.hb,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 75.w),
                        child: SizedBox(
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
                                    'What service you are looking for?',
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
                      ),
                      23.hb,
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: AppColors.lightWhite,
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
            child: 16.hb,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        width: .3,
                        color: AppColors.black.withOpacity(0.1),
                      ),
                    ),
                    child: Text(
                      "Quebec is a vibrant land of festivals, offering a wide range of events throughout the year. Whether you're a fan of music, comedy, food, or culture, there's a festival for you.",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300,
                        color: AppColors.textLightBlackColor,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  16.hb,
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Quebec’s Festival",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textLightBlackColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
                top: 16.h,
              ),
              child: Builder(
                builder: (context) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(festivals.length, (index) {
                      final page = festivals[index];

                      return Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: FestivalCard(content: page),
                      );
                    }),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
