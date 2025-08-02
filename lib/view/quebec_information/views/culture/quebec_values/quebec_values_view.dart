import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_values/widgets/values_list.dart';

class QuebecValuesView extends ConsumerWidget {
  const QuebecValuesView({super.key});

  static String route = "QuebecValuesView";

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: const SizedBox(),
            backgroundColor: AppColors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.w),
              title: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const BackArrowWidget(),
                  Text(
                    'Quebec Values',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.primaryColorTemp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  28.wb,
                ],
              ),
            ),
          ),

          // Image header that scrolls away
          SliverAppBar(
            expandedHeight: 155.h,
            pinned: false,
            // Allow it to scroll away
            floating: false,
            leading: const SizedBox(),
            backgroundColor: AppColors.white,
            elevation: 0,
            shadowColor: AppColors.lightWhite,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.w),
              centerTitle: true,
              title: Image.asset(
                Images.quebecValuesPng,
                height: 120.h,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: 32.hb,
          ),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  Text(
                    'Quebec Values',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.primaryColorTemp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  16.hb,
                  const ValuesTilesList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
