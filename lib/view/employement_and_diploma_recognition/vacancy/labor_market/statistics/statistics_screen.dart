import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/statistics/widget/build_employment_statistics.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../component_library/custom_widgets/round_under_line_tab_indicator.dart';
import '../../../../../component_library/utils/constants/constants.dart';
import 'widget/build_statistics_location.dart';
import 'widget/build_integration_resources.dart';

class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});

  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectStatisticCity);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(pageSidePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const AppBarWithArrowIconNew(title: "Statistics"),
              BuildStatisticsLocation(cityName: selectedCity),
              16.hb,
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
                    text: "Employment Statistics",
                  ),
                  Tab(text: "Integration Resources"),
                ],
              ),
              Container(
                width: double.infinity,
                height: 1.5, // Adjust thickness as needed
                color: Colors.grey.withOpacity(0.3), // Light grey divider
              ),
              SizedBox(height: 10.sp),
              Expanded(
                child: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _tabController,
                  children: const [
                    BuildEmploymentStatistics(),
                    BuildIntegrationResources(),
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
