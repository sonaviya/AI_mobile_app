import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/city/city_model.dart';

final foodCitiesProvider = Provider<List<CityModel>>((ref) {
  return [
    CityModel(image: '', name: 'Quebec City'),
    CityModel(image: '', name: 'Montreal City'),
    CityModel(image: '', name: 'Gatineau City'),
    CityModel(image: '', name: 'Granby City'),
    CityModel(image: '', name: 'Trois-Rivières City'),
    CityModel(image: '', name: 'Sherbrooke City'),
  ];
});

final selectedFoodCityProvider = StateProvider<CityModel>((ref) {
  final cities = ref.watch(foodCitiesProvider);
  return cities.first;
});
