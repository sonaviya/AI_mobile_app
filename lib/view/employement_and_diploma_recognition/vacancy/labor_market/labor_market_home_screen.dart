import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/widget/labor_market_navbar.dart';
import 'job_search_insight/job_insight_screen.dart';
import 'trending/trending_screen.dart';
import 'statistics/statistics_screen.dart';

class LaborMarketHomeScreen extends ConsumerStatefulWidget {
  const LaborMarketHomeScreen({super.key});

  static String route = "LaborMarketHomeScreen";

  @override
  ConsumerState<LaborMarketHomeScreen> createState() =>
      _LaborMarketHomeScreenState();
}

class _LaborMarketHomeScreenState extends ConsumerState<LaborMarketHomeScreen> {
  Widget view(LaborMarketBottomNavItem item) {
    return switch (item) {
      LaborMarketBottomNavItem.trending => const TrendingScreen(),
      LaborMarketBottomNavItem.statistics => const StatisticsScreen(),
      LaborMarketBottomNavItem.jobInsight => const JobSearchInsightScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = ref.watch(LaborMarketNavItemProvider);
    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: view(currentItem),
            ),
            // 8.hb,
            const LaborMarketBottomNavBar(
              currentIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}
