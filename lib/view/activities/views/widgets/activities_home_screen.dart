import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import 'package:ir_mobile_app/view/activities/views/events_view.dart';
import 'package:ir_mobile_app/view/activities/views/favorites_view.dart';
import 'package:ir_mobile_app/view/activities/views/tickets_view.dart';
import 'package:ir_mobile_app/view/activities/views/widgets/activities_custom_bottom_navbar.dart';
import '../dashboard_view.dart';
class ActivitiesHomeScreen extends ConsumerStatefulWidget {
  const ActivitiesHomeScreen({super.key});

  static String route = "ActivitiesHomeScreen";

  @override
  ConsumerState<ActivitiesHomeScreen> createState() => _ActivitiesHomeScreenState();
}

class _ActivitiesHomeScreenState extends ConsumerState<ActivitiesHomeScreen> {
  Widget view(ActivitiesBottomNavItem item) {
    return switch (item) {
      ActivitiesBottomNavItem.events => const EventsView(),
      ActivitiesBottomNavItem.tickets => const TicketsView(),
      ActivitiesBottomNavItem.favorites => const FavoritesView(),
      ActivitiesBottomNavItem.dashboard => const DashboardView(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = ref.watch(ActivitiesNavItemProvider);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.lightWhite,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: view(currentItem),
            ),
            const ActivitiesCustomBottomNavBar(
              currentIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}
