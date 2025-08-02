import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api/api_url.dart';
import '../../../../api/base_service.dart';


class WeatherState {
  final Map<String, dynamic> currentWeather;
  final List<dynamic> weeklyForecast;
  final Map<String, dynamic> cityData;

  WeatherState(
      {required this.currentWeather,
      required this.weeklyForecast,
      required this.cityData});
}

final weatherProviderT =
    FutureProvider.family<WeatherState, String>((ref, cityName) async {


  final response = await BaseService().get(
      'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=${ApiUrl.weatherApiKey}',
      isShowMessage: false);
  if (response.statusCode == 200) {
    final data = response.data;
    final currentWeather = data['list'][0];
    final cityData = data['city'];

    final List<dynamic> hourlyData = data['list'];
    Map<String, dynamic> groupedByDate = {};

    for (var item in hourlyData) {
      String date = item['dt_txt'].split(' ')[0];

      double tempInKelvin = (item['main']['temp'] as num).toDouble();
      item['main']['temp'] = tempInKelvin - 273.15;

      if (!groupedByDate.containsKey(date)) {
        groupedByDate[date] = item;
      }
    }

    final weeklyForecast = groupedByDate.values.toList();
    return WeatherState(
        currentWeather: currentWeather,
        weeklyForecast: weeklyForecast,
        cityData: cityData);
  } else {
    throw Exception('Failed to fetch weather data');
  }
});
