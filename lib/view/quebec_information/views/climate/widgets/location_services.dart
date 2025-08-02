import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:flutter/foundation.dart';

enum LocationPermissionStatus {
  granted,
  denied,
  deniedForever,
}

class LocationService {
  /// Checks and requests location permissions
  static Future<LocationPermissionStatus> handlePermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return LocationPermissionStatus.denied;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return LocationPermissionStatus.deniedForever;
    }
    return LocationPermissionStatus.granted;
  }

  /// Gets the user's current city based on GPS coordinates
  static Future<String?> getCurrentCity() async {
    LocationPermissionStatus permissionStatus = await handlePermission();

    if (permissionStatus == LocationPermissionStatus.denied) {
      return null;
    } else if (permissionStatus == LocationPermissionStatus.deniedForever) {
      return null;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );

      List<Placemark> placeMarks =
      await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placeMarks.isNotEmpty) {
        return placeMarks.first.locality;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching location: $e");
      }
    }

    return null;
  }
}
