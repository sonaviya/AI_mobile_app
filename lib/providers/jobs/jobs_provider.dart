import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/api_services/job_services.dart';
import '../../api_model_classes/current_trends_model.dart';

final currentTrendsProvider =
StateNotifierProvider<CurrentTrendsNotifier, List<CurrentTrendsData>>(
        (ref) {
      return CurrentTrendsNotifier();
    });

class CurrentTrendsNotifier extends StateNotifier<List<CurrentTrendsData>> {
  CurrentTrendsNotifier() : super([]) {
    fetchCurrentTrends();
  }

  Future<void> fetchCurrentTrends() async {
    final data = await JobServices.getCurrentTrends();
    if (data != null && data.data!.isNotEmpty) {
      state = data.data!; // Update state with fetched data
    }
  }
}

// Filtering the data based on category
final growingSectorsProvider = Provider<List<CurrentTrendsData>>((ref) {
  final trends = ref.watch(currentTrendsProvider);
  return trends.where((item) => item.category == "growing_sectors").toList();
});

final demandProfessionalsProvider = Provider<List<CurrentTrendsData>>((ref) {
  final trends = ref.watch(currentTrendsProvider);
  return trends
      .where((item) => item.category == "demand_professionals")
      .toList();
});