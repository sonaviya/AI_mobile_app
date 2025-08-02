import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import 'package:ir_mobile_app/view/calendar/calendar_view.dart';
// import this
import 'package:ir_mobile_app/view/dashboard/dashboard_screen.dart';
import 'package:ir_mobile_app/view/dashboard/news_screen.dart';
import 'package:ir_mobile_app/view/home/widgets/bottom_nav_bar.dart';
import 'package:ir_mobile_app/view/notifications/notification_screen.dart';
import 'package:ir_mobile_app/view/profile/profile_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  static String route = "Home";

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Widget view(BottomNavItem item) {
    return switch (item) {
      BottomNavItem.home => const DashboardScreen(),
      BottomNavItem.profile => const ProfileScreen(),
      BottomNavItem.calendar => const CalendarView(),
      BottomNavItem.community =>  NewsScreen(),
      BottomNavItem.notification => const NotificationScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = ref.watch(navItemProvider);
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //     statusBarColor:AppColors.textLightBlackColor1
    // ));
    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: Column(
        children: [
          Expanded(
            child: view(currentItem),
          ),
          8.hb,
          const CustomBottomNavBar(currentIndex: 0,),
        ],
      ),
    );
  }
}
