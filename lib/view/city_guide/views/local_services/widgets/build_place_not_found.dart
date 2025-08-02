import 'package:flutter/material.dart';

class BuildPlaceNotFound extends StatelessWidget {
  final String selectedCity; // ✅ Make it final
  final String selectedService; // ✅ Make it final

  const BuildPlaceNotFound({super.key, required this.selectedCity,required this.selectedService});


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("No places found for $selectedService in $selectedCity."),
    );
  }
}
