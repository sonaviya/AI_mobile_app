import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api/api_services/cities_services.dart';
import '../../api_model_classes/quebec_information/cities_model.dart';

final citiesTProvider = FutureProvider<List<CitiesModelData>>((ref) async {
  return await fetchLegalAids();
});

final selectedCityProvider = StateProvider<CitiesModelData?>((ref) => null);

Future<List<CitiesModelData>> fetchLegalAids() async {
  final response = await CitiesService.getCities("all");

  if (response != null && response.data != null) {
    return response.data!; // Response.data is already a List<CitiesModelData>.
  } else {
    throw Exception('Failed to load legal aids');
  }
}

final searchCityQueryProvider = StateProvider<String>((ref) => '');
final selectedWeatherCityProvider = StateProvider<String?>((ref) => null);
final selectAvailableActivityCity = StateProvider<String?>((ref) => null);
final selectSchoolCity = StateProvider<String?>((ref) => null);
final selectCityActivitiesDashboardCity = StateProvider<String?>((ref) => null);
final selectCityActivitiesEventsCity = StateProvider<String?>((ref) => null);
final selectTrendingCity = StateProvider<String?>((ref) => null);
final selectStatisticCity = StateProvider<String?>((ref) => null);
final selectedCityGuideProvider = StateProvider<String?>((ref) => null);
final selectedCityAvailableActivitiesProvider = StateProvider<String?>((ref) => null);
final selectedCityGuideHomeProvider = StateProvider<String?>((ref) => null);
final selectCityMap = StateProvider<String?>((ref) => null);

final citySearchProvider = StateNotifierProvider<CitySearchNotifier, List<String>>((ref) {
  return CitySearchNotifier();
});

class CitySearchNotifier extends StateNotifier<List<String>> {
  CitySearchNotifier() : super([]);

  final Dio _dio = Dio();
  final String _apiKey = "AIzaSyBG_u4Esz5WxxwTRtJF47yxR2wOxuDATUo";

  Future<void> getCitySuggestions(String input) async {
    if (input.isEmpty) {
      state = [];
      return;
    }

    try {
      final response = await _dio.get(
        "https://maps.googleapis.com/maps/api/place/autocomplete/json",
        queryParameters: {
          "input": input,
          "types": "(cities)",
          "key": _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        state = List<String>.from(data['predictions'].map((item) => item['description']));
      } else {
        state = [];
      }
    } catch (e) {
      state = [];
    }
  }

  void clearSuggestions() {
    state = [];
  }
}
