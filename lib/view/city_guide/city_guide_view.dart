import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/city_guide/widgets/build_city_guide_search_bar.dart';
import 'package:ir_mobile_app/view/city_guide/widgets/build_header.dart';
import 'package:ir_mobile_app/view/city_guide/widgets/build_local_producers.dart';
import 'package:ir_mobile_app/view/city_guide/widgets/city_guide_list.dart';

class CityGuideScreen extends ConsumerStatefulWidget {
  const CityGuideScreen({super.key});

  static String route = "CityGuideScreen";

  @override
  ConsumerState<CityGuideScreen> createState() => _CityGuideScreenState();
}

class _CityGuideScreenState extends ConsumerState<CityGuideScreen> {
  bool collapsed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                children: [
                  const BuildHeader(),
                  20.hb,
                  const BuildCityGuideSearchBar(),
                  20.hb,
                  const CityGuideList(),
                  20.hb,
                  const BuildLocalProducers(),
                ],
              ),
            ),
          ),
        ));
  }
}
