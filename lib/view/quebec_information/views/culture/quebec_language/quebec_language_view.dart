import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class QuebecLanguageView extends ConsumerWidget {
  const QuebecLanguageView({super.key});

  static String route = "QuebecLanguageView";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 250.h,
            backgroundColor: Colors.white,
            leading: const SizedBox(),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    height: 300.h,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      // borderRadius: BorderRadius.circular(32.r),
                      image: DecorationImage(
                        image: AssetImage(Images.quebecLanguagePng),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8.w,
                    top: 50.h,
                    child: const BackButtonWidget(),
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
            centerTitle: true,
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  Text(
                    'Quebec Language',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                  16.hb,
                  Row(
                    children: [
                      SizedBox(
                        width: 70.w,
                        child: Stack(
                          children: [
                            Image.asset(
                              Images.language1Png,
                              height: 24.r,
                              width: 24.r,
                            ),
                            Positioned(
                              left: 20.w,
                              child: Image.asset(
                                Images.language2Png,
                                height: 24.r,
                                width: 24.r,
                              ),
                            ),
                            Positioned(
                              left: 37.w,
                              child: Image.asset(
                                Images.language3Png,
                                height: 24.r,
                                width: 24.r,
                              ),
                            )
                          ],
                        ),
                      ),
                      8.wb,
                      Container(
                        height: 24.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0D1F51).withOpacity(.3),
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: Center(
                          child: Text(
                            'language',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  24.hb,
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.white,
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.4,
                          color: AppColors.black,
                          height: 1.7.h,
                        ),
                        children: const [
                          TextSpan(
                            text: 'French',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: '''
      is the official language of Quebec.
      Deeply ingrained in its identity and culture, as a province within a predominantly English-speaking country, Quebec's commitment to preserving its French heritage is a testament to its unique character. The province has enacted robust language laws to protect and promote French, making it a vital part of daily life and a cornerstone of its cultural identity.  
      
      ''',
                          ),
                          TextSpan(
                            text: 'While English ',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: '''is also spoken.
      Particularly in larger urban areas, French remains the language of choice for most Quebecers. This linguistic distinctiveness contributes significantly to the province's cultural vibrancy and sense of community.  
                    ''',
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
