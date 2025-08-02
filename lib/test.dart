// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class CitySearchScreen extends StatefulWidget {
//   @override
//   _CitySearchScreenState createState() => _CitySearchScreenState();
// }
//
// class _CitySearchScreenState extends State<CitySearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   List<dynamic> _suggestions = [];
//   String _apiKey = "AIzaSyBG_u4Esz5WxxwTRtJF47yxR2wOxuDATUo";
//
//   void _getCitySuggestions(String input) async {
//     if (input.isEmpty) {
//       setState(() {
//         _suggestions = [];
//       });
//       return;
//     }
//
//     final url =
//         "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&types=(cities)&key=$_apiKey";
//     final response = await http.get(Uri.parse(url));
//
//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       setState(() {
//         _suggestions = data['predictions'];
//       });
//     } else {
//       print("Failed to fetch suggestions: ${response.body}");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("City Search")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _searchController,
//               onChanged: _getCitySuggestions,
//               decoration: InputDecoration(
//                 labelText: "Search for a city",
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.search),
//               ),
//             ),
//             SizedBox(height: 16),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: _suggestions.length,
//                 itemBuilder: (context, index) {
//                   final suggestion = _suggestions[index]['description'];
//                   return ListTile(
//                     leading: Icon(Icons.location_city),
//                     title: Text(suggestion),
//                     onTap: () {
//                       // Handle city selection
//                       print("Selected City: $suggestion");
//                       _searchController.text = suggestion;
//                       setState(() {
//                         _suggestions = [];
//                       });
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:google_places_flutter/google_places_flutter.dart';
//
//
// class MapScreen extends StatefulWidget {
//   @override
//   _MapScreenState createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late GoogleMapController mapController;
//   LatLng _initialPosition =
//       LatLng(37.7749, -122.4194); // Default to San Francisco
//
//   void _onMapCreated(GoogleMapController controller) {
//     mapController = controller;
//   }
//
//   void _moveToLocation(LatLng location) {
//     mapController.animateCamera(CameraUpdate.newLatLngZoom(location, 14));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Google Maps Search Example")),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: GooglePlaceAutoCompleteTextField(
//               textEditingController: TextEditingController(),
//               googleAPIKey: "AIzaSyBG_u4Esz5WxxwTRtJF47yxR2wOxuDATUo",
//               // Replace with your API key
//               inputDecoration: InputDecoration(
//                 hintText: "Search places...",
//                 border: OutlineInputBorder(),
//               ),
//               debounceTime: 800,
//               isLatLngRequired: true,
//               getPlaceDetailWithLatLng: (placeDetail) {
//                 LatLng selectedLocation = LatLng(
//                   double.parse(placeDetail.lat.toString()),
//                   double.parse(placeDetail.lng.toString()),
//                 );
//                 _moveToLocation(selectedLocation);
//               },
//               itemClick: (prediction) {
//                 FocusScope.of(context).unfocus();
//               },
//             ),
//           ),
//           Expanded(
//             child: GoogleMap(
//               onMapCreated: _onMapCreated,
//               initialCameraPosition: CameraPosition(
//                 target: _initialPosition,
//                 zoom: 11.0,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:table_calendar/table_calendar.dart';

class NearbyPlacesSearch extends StatefulWidget {
  @override
  _NearbyPlacesSearchState createState() => _NearbyPlacesSearchState();
}

class _NearbyPlacesSearchState extends State<NearbyPlacesSearch> {
  late GoogleMapController mapController;
  LatLng _currentPosition = LatLng(37.7749, -122.4194); // Default to San Francisco
  final String apiKey = "AIzaSyBG_u4Esz5WxxwTRtJF47yxR2wOxuDATUo";

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = LatLng(position.latitude, position.longitude);
    });

    mapController.animateCamera(
      CameraUpdate.newLatLngZoom(_currentPosition, 15),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _currentPosition,
              zoom: 15,
            ),
            onMapCreated: (GoogleMapController controller) {
              mapController = controller;
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          Positioned(
            top: 50,
            left: 15,
            right: 15,
            child: Material(
              elevation: 5,
              borderRadius: BorderRadius.circular(10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search nearby places...",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                ),
                onTap: () {
                  _showPlacePicker();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPlacePicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 400,
          child: GooglePlaceAutoCompleteTextField(
            textEditingController: TextEditingController(),
            googleAPIKey: apiKey,
            debounceTime: 800,
            isLatLngRequired: true,
            getPlaceDetailWithLatLng: (prediction) {
              double lat = double.parse(prediction.lat!);
              double lng = double.parse(prediction.lng!);

              setState(() {
                _currentPosition = LatLng(lat, lng);
              });

              mapController.animateCamera(
                CameraUpdate.newLatLngZoom(_currentPosition, 15),
              );
              Navigator.pop(context);
            },
            itemClick: (prediction) {},
          ),
        );
      },
    );
  }
}


// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CalendarScreen(),
//     );
//   }
// }


// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CalendarScreen(),
//     );
//   }
// }

class CalendarScreen extends StatefulWidget {
  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late CalendarFormat _calendarFormat;
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  late Map<DateTime, List<Event>> _events;

  @override
  void initState() {
    super.initState();
    _calendarFormat = CalendarFormat.month;
    _focusedDay = DateTime.now();
    _selectedDay = _focusedDay;

    // Normalize event keys (set time to midnight)
    _events = {
      DateTime(2024, 9, 2): [Event('Meeting')],
      DateTime(2024, 9, 10): [Event('Conference'), Event('Conference 1')], // Combine events
      DateTime(2024, 9, 15): [Event('Project Deadline')],
      DateTime(2024, 9, 22): [Event('Review')],
      DateTime(2024, 9, 29): [Event('Submission')],
    };
  }

  // Normalize selected date for lookup
  List<Event> _getEventsForDay(DateTime day) {
    DateTime normalizedDay = DateTime(day.year, day.month, day.day);
    return _events[normalizedDay] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calendar")),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime(2020),
            lastDay: DateTime(2030),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            eventLoader: _getEventsForDay,
            calendarStyle: CalendarStyle(
              markerDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              markersMaxCount: 3, // Limit dots per day
            ),
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, date, events) {
                if (events.isNotEmpty) {
                  List<Event> eventList = events.cast<Event>(); // Ensure it's a List<Event>

                  return Positioned(
                    bottom: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: eventList.take(3).map((event) {
                        int index = eventList.indexOf(event); // Get event index

                        // Assign different colors based on the event index (or event type)
                        List<Color> eventColors = [Colors.green, Colors.blue, Colors.black];
                        Color dotColor = eventColors[index % eventColors.length];

                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 2),
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: dotColor,
                            shape: BoxShape.circle,
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }
                return SizedBox.shrink();
              },
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _getEventsForDay(_selectedDay).length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_getEventsForDay(_selectedDay)[index].title),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Event {
  final String title;
  Event(this.title);
}

