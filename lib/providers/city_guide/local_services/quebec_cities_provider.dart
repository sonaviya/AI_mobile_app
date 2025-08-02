import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../api/api_services/cities_services.dart';

// Provider to fetch Quebec cities
final quebecCitiesProvider = FutureProvider<List<String>>((ref) async {
  return await fetchQuebecCities();
});

// Fetch city list from API
Future<List<String>> fetchQuebecCities() async {
  final response = await CitiesService.fetchCities();

  if (response.data != null) {
    return response.data!;
  } else {
    throw Exception('Failed to load cities');
  }
}

// StateNotifier to manage city filtering
class CitySearchNotifier extends StateNotifier<List<String>> {
  CitySearchNotifier(this.ref) : super([]) {
    _initializeCities();
  }

  final Ref ref;
  List<String> _allCities = [];

  // Fetch cities from provider and initialize
  Future<void> _initializeCities() async {
    final cities = await ref.read(quebecCitiesProvider.future);
    _allCities = cities;
    state = cities; // Initial list
  }

  // Filter cities based on search input
  void filterCities(String query) {
    if (query.isEmpty) {
      state = _allCities; // Reset to full list
    } else {
      state = _allCities
          .where((city) => city.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}

// Provider for CitySearchNotifier
final citySearchProviderLocal =
    StateNotifierProvider<CitySearchNotifier, List<String>>((ref) {
  return CitySearchNotifier(ref);
});


