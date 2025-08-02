import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/widgets/climate_tiles_list.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/widgets/weather_forecast_widget.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/widgets/location_services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../providers/cities_provider/cities_provider.dart';

class QuebecClimate extends ConsumerStatefulWidget {
  const QuebecClimate({super.key});

  @override
  ConsumerState<QuebecClimate> createState() => _QuebecClimateState();
}

class _QuebecClimateState extends ConsumerState<QuebecClimate> {
  bool checkWeather = false;
  String? selectedCity;

  @override
  void initState() {
    super.initState();
    _fetchCurrentCity();
  }

  /// Fetch the current city and update the UI
  Future<void> _fetchCurrentCity() async {
    LocationPermissionStatus permissionStatus = await LocationService.handlePermission();

    if (permissionStatus == LocationPermissionStatus.denied) {
      Fluttertoast.showToast(msg: "Location permission denied. Please allow access.");
      return;
    } else if (permissionStatus == LocationPermissionStatus.deniedForever) {
      Fluttertoast.showToast(msg: "Location permission denied permanently. Enable it from settings.");
      openAppSettings();
      return;
    }

    String? city = await LocationService.getCurrentCity();
    if (city != null && mounted) {
      setState(() {
        selectedCity = city;
      });
      ref.read(selectedWeatherCityProvider.notifier).state = city;
    }
  }

  @override
  Widget build(BuildContext context) {
    return checkWeather
        ? Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: BackButtonWidget(onTap: () {
            setState(() {
              checkWeather = false;
            });
          }),
        ),
        16.hb,
        const WeatherForecastWidget(),
      ],
    )
        : Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(100.r),
          onTap: () async {
            await _fetchCurrentCity(); // Ensure permission is checked before showing weather
            if (selectedCity != null) {
              setState(() {
                checkWeather = true;
              });
            }
          },
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.textLightBlackColor1.withOpacity(0.03),
              border: Border.all(
                color: AppColors.textLightBlackColor1.withOpacity(0.15),
              ),
              borderRadius: BorderRadius.circular(100.r),
            ),
            padding: EdgeInsets.all(12.r),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Check the Weather Forecast',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                CircleAvatar(
                  backgroundColor: AppColors.primaryColor,
                  radius: 12.r,
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 16.r,
                    color: AppColors.white,
                  ),
                )
              ],
            ),
          ),
        ),
        16.hb,
        const ClimateTilesList(),
      ],
    );
  }
}
