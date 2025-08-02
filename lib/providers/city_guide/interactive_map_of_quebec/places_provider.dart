import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ir_mobile_app/api_model_classes/local_service_place_model.dart';
import 'package:ir_mobile_app/providers/selected_service_provider/selected_service_provider.dart';
import '../../../api/api_url.dart';
import '../../../api_model_classes/PlaceModelTemp.dart';
import '../../../models/place/place.dart';

final selectedPlaceProvider = StateProvider<PlaceModel?>((ref) => null);
final placesApiProvider =
    FutureProvider.family<PlaceModelTemp?, String>((ref, city) {
  final selectedPlace = ref.watch(selectedPlaceProvider);
  final placeType = selectedPlace?.type ?? "";
  return fetchPlaces(placeType, city);
});

Future<PlaceModelTemp> fetchPlaces(String placeType, String? city) async {
  final url =
      "${ApiUrl.placesApi}?query=$placeType+in+$city&key=${ApiUrl.googleApiKey}";

  try {
    final response = await Dio().get(url);
    if (response.statusCode == 200) {
      if (response.data['results'] != null &&
          response.data['results'].isNotEmpty) {
        return PlaceModelTemp.fromJson(response.data);
      } else {
        throw Exception("No places found for $placeType");
      }
    } else {
      throw Exception("Failed to load places");
    }
  } catch (e) {
    throw Exception("Error fetching places: $e");
  }
}

class PolylineNotifier extends StateNotifier<Set<Polyline>> {
  PolylineNotifier() : super({});

  void setPolyline(List<LatLng> route) {
    state = {
      Polyline(
        polylineId: const PolylineId("route"),
        color: Colors.blue,
        width: 5,
        points: route,
      ),
    };
  }
}

final polylineNotifierProvider =
    StateNotifierProvider<PolylineNotifier, Set<Polyline>>((ref) {
  return PolylineNotifier();
});
final selectedPlaceLatLngProvider = StateProvider<LatLng?>((ref) => null);
final polylineProvider =
    FutureProvider.family<List<LatLng>, (double, double, double, double)>(
        (ref, coordinate) async {
  final apiKey = ApiUrl.googleApiKey;
  final url =
      'https://maps.googleapis.com/maps/api/directions/json?origin=${coordinate.$1},${coordinate.$2}&destination=${coordinate.$3},${coordinate.$4}&key=$apiKey';

  try {
    final response = await Dio().get(url);
    if (response.statusCode == 200) {
      final routes = response.data['routes'];
      if (routes.isNotEmpty) {
        final encodedPolyline =
            routes[0]['overview_polyline']['points']; // Get encoded points
        return decodePoly(encodedPolyline); // Decode to LatLng list
      } else {
        throw Exception("No routes found");
      }
    } else {
      throw Exception("Failed to load route");
    }
  } catch (e) {
    throw Exception("Error fetching polyline: $e");
  }
});

List<LatLng> decodePoly(String encoded) {
  List<LatLng> points = [];
  int index = 0, len = encoded.length;
  int lat = 0, lng = 0;

  while (index < len) {
    int shift = 0, result = 0;
    int b;

    // Decode latitude
    do {
      b = encoded.codeUnitAt(index++) - 63;
      result |= (b & 0x1f) << shift;
      shift += 5;
    } while (b >= 0x20);
    int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
    lat += dlat;

    // Decode longitude
    shift = 0;
    result = 0;
    do {
      b = encoded.codeUnitAt(index++) - 63;
      result |= (b & 0x1f) << shift;
      shift += 5;
    } while (b >= 0x20);
    int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
    lng += dlng;

    points.add(LatLng(lat / 1E5, lng / 1E5));
  }

  return points;
}

final localServicePlacesApiProvider =
    FutureProvider.family<LocalServicePlaceModel?, String>((ref, city) async {
  final selectedService = ref.watch(selectedServiceProvider);
  final selectedServiceType = selectedService ?? "";
  return await fetchLocalServicePlaces(
    city,
    selectedServiceType,
  );
});

Future<LocalServicePlaceModel> fetchLocalServicePlaces(
    String cityName, String selectedService,
    {String? nextPageToken}) async {
  try {
    // Get the latitude and longitude from the city name
    List<geocoding.Location> locations =
        await geocoding.locationFromAddress(cityName);

    if (locations.isNotEmpty) {
      // API URL to fetch nearby services
      String url =
          'https://maps.googleapis.com/maps/api/place/textsearch/json?query=$selectedService+in+$cityName,+QC,+Canada&key=${ApiUrl.googleApiKey}';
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
          throw Exception("No places found for $selectedService in $cityName.");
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
