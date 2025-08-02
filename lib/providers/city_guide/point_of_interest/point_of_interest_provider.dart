import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import '../../../api/api_url.dart';
import '../../../api_model_classes/local_service_place_model.dart';

final selectedCategoryIndexProvider = StateProvider<int>((ref) => 0);
final selectedCategoryProvider = StateProvider<String>((ref) => "Things To Do");
final searchKeywordProvider = StateProvider<String>((ref) => "");

final availableActivitiesProvider =
    FutureProvider.family<LocalServicePlaceModel?, String>((ref, city) async {
  final selectedCategory = ref.watch(searchKeywordProvider) == "" &&
          ref.watch(searchKeywordProvider).isEmpty
      ? ref.watch(selectedCategoryProvider).replaceAll(" ", "+")
      : ref.watch(searchKeywordProvider).replaceAll(" ", "+");
  return await fetchActivities(city, selectedCategory);
});

Future<LocalServicePlaceModel> fetchActivities(
    String cityName, String selectedKeyword,
    {String? nextPageToken}) async {
  try {
    // Get the latitude and longitude from the city name
    List<geocoding.Location> locations =
        await geocoding.locationFromAddress(cityName);

    if (locations.isNotEmpty) {
      double lat = locations[0].latitude;
      double lng = locations[0].longitude;

      // API URL to fetch nearby services
      String url =
          '${ApiUrl.placesNearByApi}?location=$lat,$lng&radius=5000&keyword=$selectedKeyword&key=${ApiUrl.googleApiKey}';
      if (nextPageToken != null) {
        url += "&pagetoken=$nextPageToken";
      }

      final response = await Dio().get(url);

      if (response.statusCode == 200) {
        // Check if results exist
        if (response.data['results'] != null &&
            response.data['results'].isNotEmpty) {
          // Parse the response to PlaceModelTemp
          return LocalServicePlaceModel.fromJson(response.data);
        } else {
          throw Exception("No places found for $selectedKeyword in $cityName.");
        }
      } else {
        throw Exception("Failed to load data: ${response.statusCode}");
      }
    } else {
      throw Exception("Could not find location for city: $cityName");
    }
  } catch (e) {
    throw Exception("Error fetching local service places: $e");
  }
}
