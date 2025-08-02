import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/saved/saved_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/widget/build_growing_sector.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/widget/build_on_demand_profession.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/widget/build_trending_location.dart';
import '../../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../../../../providers/cities_provider/cities_provider.dart';

class TrendingScreen extends ConsumerStatefulWidget {
  static const String route = "TrendingScreen";

  const TrendingScreen({super.key});

  @override
  ConsumerState<TrendingScreen> createState() => _TrendingScreenState();
}

class _TrendingScreenState extends ConsumerState<TrendingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose(); // Dispose controller to prevent memory leaks
    super.dispose();
  }

  String? backRoute = "";
  int selectIndex = 0;

  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectTrendingCity);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBarWithArrowIconNew(title: 'Trending'),
              BuildTrendingLocation(cityName: selectedCity),
              TabBar(
                controller: _tabController,
                labelColor: AppColors.textLightBlackColor1,
                unselectedLabelColor: Colors.grey,
                indicatorColor: AppColors.primaryColor,
                indicatorSize: TabBarIndicatorSize.label,
                indicator: RoundedUnderlineTabIndicator(
                  color: AppColors.primaryColor, // Change to your color
                  width: 60.w, // Adjust width as needed
                  height: 6.h, // Adjust thickness
                ),
                labelStyle:
                    TextStyle(fontWeight: FontWeight.w500, fontSize: 13.sp),
                tabs: const [
                  Tab(
                    text: "Growing Sector",
                  ),
                  Tab(text: "On Demand Profession"),
                ],
              ),
              Container(
                width: double.infinity,
                height: 1.5, // Adjust thickness as needed
                color: Colors.grey.withOpacity(0.3), // Light grey divider
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    BuildGrowingSector(),
                    BuildOnDemandProfession(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
