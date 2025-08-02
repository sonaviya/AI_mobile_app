import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';

/// Provider to fetch the current location
final currentLocationProvider = FutureProvider<Position>((ref) async {
  // Check location permissions and fetch the current position
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Location services are disabled.');
  }
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception('Location permissions are denied.');
    }
  }
  if (permission == LocationPermission.deniedForever) {
    throw Exception('Location permissions are permanently denied.');
  }
  return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
});

// ✅ Create a model for location data
class LocationState {
  final String country;
  final String latitude;
  final String longitude;
  final bool isLoading;
  final String? error;

  LocationState({
    required this.country,
    required this.latitude,
    required this.longitude,
    this.isLoading = false,
    this.error,
  });

  // ✅ Copy with method for state updates
  LocationState copyWith({
    String? country,
    String? latitude,
    String? longitude,
    bool? isLoading,
    String? error,
  }) {
    return LocationState(
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// ✅ StateNotifier to manage location fetching
class LocationNotifier extends StateNotifier<LocationState> {
  LocationNotifier() : super(LocationState(country: '', latitude: '', longitude: '', isLoading: false));

  Future<void> fetchLocation() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled.');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied.');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied.');
      }

      // ✅ Get the current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      currentLat = position.latitude.toString();
      currentLng = position.longitude.toString();

      List<Placemark> placeMarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placeMarks.isNotEmpty) {
        currentCityName = placeMarks.first.locality ?? '';
        state = state.copyWith(
          country: placeMarks.first.country ?? 'Unknown',
          latitude: position.latitude.toString(),
          longitude: position.longitude.toString(),
          isLoading: false,
        );
      } else {
        throw Exception("Country not found");
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

// ✅ Create the provider for LocationNotifier
final locationProvider = StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  return LocationNotifier();
});