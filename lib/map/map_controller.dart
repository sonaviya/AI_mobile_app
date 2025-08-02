// import 'package:get/get.dart';
// import 'package:dio/dio.dart';
// import 'package:geolocator/geolocator.dart';
//
// class MapController extends GetxController {
//   final Dio dio = Dio();
//   final String googleApiKey = 'YOUR_GOOGLE_API_KEY'; // Add your API key here
//   var currentPosition = LatLng(40.7128, -74.0060).obs; // Default: NYC
//   var markers = <Marker>[].obs;
//   var selectedCategory = 'food_bank'.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchCurrentLocation();
//   }
//
//   Future<void> fetchCurrentLocation() async {
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       currentPosition.value = LatLng(position.latitude, position.longitude);
//       fetchNearbyPlaces();
//     } catch (e) {
//       print('Error fetching location: $e');
//     }
//   }
//
//   Future<void> fetchNearbyPlaces() async {
//     try {
//       final url =
//           'https://maps.googleapis.com/maps/api/place/nearbysearch/json?location=${currentPosition.value.latitude},${currentPosition.value.longitude}&radius=5000&type=${selectedCategory.value}&key=$googleApiKey';
//
//       final response = await dio.get(url);
//
//       if (response.statusCode == 200 && response.data['results'] != null) {
//         markers.clear();
//         for (var place in response.data['results']) {
//           markers.add(
//             Marker(
//               markerId: MarkerId(place['place_id']),
//               position: LatLng(
//                 place['geometry']['location']['lat'],
//                 place['geometry']['location']['lng'],
//               ),
//               infoWindow: InfoWindow(
//                 title: place['name'],
//                 snippet: place['vicinity'],
//               ),
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       print('Error fetching places: $e');
//     }
//   }
// }
