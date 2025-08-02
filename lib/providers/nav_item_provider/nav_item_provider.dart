import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';

final navItemProvider = StateProvider<BottomNavItem>((ref) {
  return BottomNavItem.home;
});


final jobNavItemProvider = StateProvider<JobBottomNavItem>((ref) {
  return JobBottomNavItem.vacancy;
});

final LaborMarketNavItemProvider = StateProvider<LaborMarketBottomNavItem>((ref) {
  return LaborMarketBottomNavItem.trending;
});

final HealthNavItemProvider = StateProvider<HealthBottomNavItem>((ref) {
  return HealthBottomNavItem.healthSystem;
});

final ActivitiesNavItemProvider = StateProvider<ActivitiesBottomNavItem>((ref) {
  return ActivitiesBottomNavItem.events;
});