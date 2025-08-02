import 'package:flutter_riverpod/flutter_riverpod.dart';

// Route State Provider
final routeProvider = StateNotifierProvider<RouteNotifier, String>((ref) {
  return RouteNotifier();
});


class RouteNotifier extends StateNotifier<String> {
  RouteNotifier() : super('');

  void updateRoute(String newRoute) {
    state = newRoute;
  }

  // Clear or reset the route (back navigation logic)
  void clearRoute() {
    state = '';
  }
}
