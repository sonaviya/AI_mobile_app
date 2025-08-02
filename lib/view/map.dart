import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/view/quebec_information/views/test.dart';

import '../providers/location_provider/location_provider.dart';

class MapWithFoodScreen extends ConsumerWidget {
  const MapWithFoodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch location and food providers
    final locationAsyncValue = ref.watch(currentLocationProvider);
    // final foodsAsyncValue = ref.watch(quebecFoodsListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Map'),
        backgroundColor: Colors.green,
      ),
      body: InkWell(onTap: () {
        Get.to(() =>  SeasonsScreen());
      },
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: locationAsyncValue.when(
                data: (position) {
                  print("position ${position}");
                  print("currentLat ${position.latitude}");
                  print("currentLng ${position.longitude}");
                  return Container(
                    child: Center(
                      child: Text(
                          "currentLat ${position.latitude}---currentLng ${position.longitude}"),
                    ),
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (error, stack) => Center(
                  child: Text('Error fetching location: $error'),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// import '../providers/location_provider/location_provider.dart';
//
// class MapWithFoodScreen extends ConsumerWidget {
//   const MapWithFoodScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Watch location provider
//     final locationAsyncValue = ref.watch(currentLocationProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Map'),
//         backgroundColor: Colors.green,
//       ),
//       body: locationAsyncValue.when(
//         data: (position) {
//           print("Latitude: ${position.latitude}");
//           print("Longitude: ${position.longitude}");
//
//           // Google Maps Marker
//           final Marker currentLocationMarker = Marker(
//             markerId: MarkerId('current_location'),
//             position: LatLng(position.latitude, position.longitude),
//             infoWindow: InfoWindow(
//               title: 'Current Location',
//               snippet: 'Lat: ${position.latitude}, Lng: ${position.longitude}',
//             ),
//           );
//
//           return GoogleMap(
//             initialCameraPosition: CameraPosition(
//               target: LatLng(position.latitude, position.longitude),
//               zoom: 14.0,
//             ),
//             markers: {currentLocationMarker},
//             myLocationEnabled: true, // Enables the user's current location on the map
//             myLocationButtonEnabled: true, // Enables the "current location" button
//           );
//         },
//         loading: () => const Center(
//           child: CircularProgressIndicator(),
//         ),
//         error: (error, stack) => Center(
//           child: Text('Error fetching location: $error'),
//         ),
//       ),
//     );
//   }
// }
