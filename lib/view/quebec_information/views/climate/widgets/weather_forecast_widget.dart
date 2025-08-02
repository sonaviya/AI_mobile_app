// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
//
// import '../../../../../controller/weather_controller.dart';
//
// class WeatherForecastWidget extends StatelessWidget {
//   final weatherController = Get.find<WeatherController>();
//   WeatherForecastWidget({Key? key}) : sup  er(key: key); // Removed `const` here
//
//   @override
//   Widget build(BuildContext context) {
//
//     weatherController.fetchCities();
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'Weather Forecast',
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 color: AppColors.primaryColor,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             Row(
//               children: [
//                 SvgPicture.asset(Images.location),
//                 4.wb,
//                 Obx(() {
//                   if (weatherController.cities.isEmpty) {
//                     return CircularProgressIndicator();
//                   }
//
//                   return DropdownButton<String>(
//                     hint: Text("Select City"),
//                     value: weatherController.currentWeather['city'],
//                     onChanged: (value) {
//                       if (value != null) {
//                         weatherController.fetchWeather(value);
//                       }
//                     },
//                     items: weatherController.cities.map((city) {
//                       return DropdownMenuItem(
//                         value: city,
//                         child: Text(city),
//                       );
//                     }).toList(),
//                   );
//                 }),
//     Obx(() {
//     if (weatherController.isLoading.value) {
//     return CircularProgressIndicator();
//     }
//
//     final weather = weatherController.currentWeather;
//     final forecast = weatherController.dailyForecast;
//
//     return Column(
//     children: [
//     Text(
//     weather['temperature'].toString() + "°",
//     style: TextStyle(fontSize: 40),
//     ),
//     Text(weather['weather']),
//     SizedBox(height: 20),
//     Text("Weekly Forecast"),
//     SizedBox(height: 10),
//     Row(
//     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//     children: forecast.map((temp) {
//     return Column(
//     children: [
//     Text(temp.toString() + "°"),
//     ],
//     );
//     }).toList(),
//     ),
//     ],
//     );
//     }),
//                 // Text(
//                 //   'Quebec City, Quebec',
//                 //   style: TextStyle(
//                 //     fontSize: 12.sp,
//                 //     color: AppColors.primaryColor,
//                 //     fontWeight: FontWeight.w400,
//                 //   ),
//                 // ),
//                 4.wb,
//                 Icon(
//                   Icons.keyboard_arrow_down,
//                   color: AppColors.primaryColor,
//                 ),
//               ],
//             )
//           ],
//         ),
//         26.hb,
//         Text(
//           'Quebec City, Quebec',
//           style: TextStyle(
//             fontSize: 16.sp,
//             color: AppColors.primaryColor,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         8.hb,
//         Text(
//           'Monday, 31 July 2024',
//           style: TextStyle(
//             fontSize: 12.sp,
//             color: AppColors.primaryColor.withOpacity(0.6),
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//         16.hb,
//         Container(
//           padding: EdgeInsets.symmetric(
//             vertical: 2.h,
//             horizontal: 8.w,
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.primaryColor.withOpacity(0.3),
//             borderRadius: BorderRadius.circular(100.r),
//           ),
//           child: Text(
//             'Cloudy',
//             style: TextStyle(
//               fontSize: 12.sp,
//               color: AppColors.primaryColor.withOpacity(0.6),
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//         ),
//         16.hb,
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               '28',
//               style: TextStyle(
//                 fontSize: 80.sp,
//                 color: AppColors.primaryColor,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             Text(
//               '°',
//               style: TextStyle(
//                 fontSize: 56.sp,
//                 color: AppColors.primaryColor,
//               ),
//             ),
//           ],
//         ),
//         16.hb,
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               padding: EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: AppColors.black.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Daily Summary',
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.primaryColor,
//                     ),
//                   ),
//                   8.hb,
//                   Text(
//                     "Now it seems that +25∘ but in fact +28∘. It’s cloudy now because of the heavy rain today",
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.w300,
//                       color: AppColors.primaryColor.withOpacity(0.8),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             16.hb,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Weekly Forecast',
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.primaryColor,
//                   ),
//                 ),
//                 CircleAvatar(
//                   backgroundColor: AppColors.primaryColor,
//                   radius: 12.r,
//                   child: Icon(
//                     Icons.arrow_forward_rounded,
//                     size: 16.r,
//                     color: AppColors.white,
//                   ),
//                 )
//               ],
//             ),
//             16.hb,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: List.generate(
//                 4,
//                 (index) {
//                   return _buildWeeklyForecastCard(
//                     temp: '25°',
//                     date: '01 Aug',
//                   );
//                 },
//               ),
//             ),
//             24.hb,
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildWeeklyForecastCard({
//     required String date,
//     required String temp,
//   }) {
//     return Container(
//       height: 88.h,
//       width: 79.w,
//       padding: EdgeInsets.symmetric(
//         vertical: 10.h,
//       ),
//       decoration: BoxDecoration(
//         color: AppColors.primaryColor,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             temp,
//             style: TextStyle(
//               fontSize: 16.sp,
//               fontWeight: FontWeight.w300,
//               color: AppColors.white,
//             ),
//           ),
//           Text(
//             date,
//             style: TextStyle(
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w600,
//               color: AppColors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:ir_mobile_app/api/api_url.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/widgets/weather_select_city_widget.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/widgets/web_view_screen.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/cities_provider/cities_provider.dart';
import '../../../../../providers/community_filter_provider/community_filter_provider.dart';
import '../../../../../providers/quebec_information/climate/weather_provider/weather_provider.dart';

class WeatherForecastWidget extends ConsumerStatefulWidget {
  const WeatherForecastWidget({super.key});

  @override
  WeatherForecastWidgetState createState() => WeatherForecastWidgetState();
}

class WeatherForecastWidgetState extends ConsumerState<WeatherForecastWidget> {
  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectedWeatherCityProvider);
    final weatherState = ref.watch(weatherProviderT(selectedCity ?? ''));
    if (selectedCity == null) {
      return Shimmer.fromColors(
          baseColor: Colors.grey.shade100,
          highlightColor: Colors.grey.shade300,
          child: Column(
            children: [
              Container(
                height: 20.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: 120,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: 200,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: 120,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 90.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 80.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Row(
                children: [
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                  10.wb,
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                  10.wb,
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                  10.wb,
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                ],
              )
            ],
          ));
    }
    return weatherState.when(
      loading: () => Shimmer.fromColors(
          baseColor: Colors.grey.shade100,
          highlightColor: Colors.grey.shade300,
          child: Column(
            children: [
              Container(
                height: 20.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: 120,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: 200,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: 120,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 90.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 80.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Container(
                height: 20.h,
                width: double.infinity,
                color: AppColors.darkGrey,
              ),
              10.hb,
              Row(
                children: [
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                  10.wb,
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                  10.wb,
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                  10.wb,
                  Container(
                    height: 90.h,
                    width: 90.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.darkGrey,
                    ),
                  ),
                ],
              )
            ],
          )),
      error: (error, _) => Center(child: Text('Error: ${error.toString()}')),
      data: (weather) {
        final currentWeather = weather.currentWeather;
        final weeklyForecast = weather.weeklyForecast;
        final cityData = weather.cityData;
        final formattedDate =
            DateFormat('EEEE, dd MMMM yyyy').format(DateTime.now());

        return Padding(
          padding: EdgeInsets.all(16.0.w),
          child: RefreshIndicator(
            onRefresh: () async {
              ref.read(weatherProviderT(selectedCity));
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Weather Forecast',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(Images.location),
                          InkWell(
                            onTap: () {
                              Future.delayed(Duration.zero, () {
                                ref.read(searchQueryProvider.notifier).state =
                                    ''; // Clear search query on re-entry
                              });
                              showModalBottomSheet(
                                context: context,
                                scrollControlDisabledMaxHeightRatio: 0.9,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(16.r),
                                    topRight: Radius.circular(16.r),
                                  ),
                                ),
                                builder: (context) {
                                  return  WeatherSelectCityWidget(
                                    selectedWeatherCityProviderTemp: selectedWeatherCityProvider,
                                  );
                                },
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: Row(
                                children: [
                                  Text(
                                    selectedCity,
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.primaryColorTemp,
                                    ),
                                  ),
                                  4.wb,
                                  Icon(
                                    Icons.keyboard_arrow_down,
                                    size: 20.r,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  8.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        selectedCity,
                        style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black),
                      ),
                    ],
                  ),
                  8.hb,
                  Center(
                    child: Text(
                      formattedDate,
                      style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColorTemp.withOpacity(0.6)),
                    ),
                  ),
                  8.hb,
                  Center(
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 2.h, horizontal: 8.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D1F51).withOpacity(0.3),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Text(
                        currentWeather['weather'][0]['main'],
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF0D1F51).withOpacity(0.6),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CachedNetworkImage(
                        imageUrl:
                            "${ApiUrl.openWeatherIconUrl + currentWeather['weather'][0]['icon']}@2x.png",
                        fit: BoxFit.cover,
                        progressIndicatorBuilder: (context, url, progress) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey.shade100,
                            highlightColor: Colors.grey.shade300,
                            child: Container(
                              height: 50.r,
                              width: 50.r,
                              color: AppColors.darkGrey,
                            ),
                          );
                        },
                      ),
                      Expanded(
                        child: Text(
                          '${currentWeather['main']['temp'].round()}°C',
                          style: TextStyle(
                            fontSize: 80.sp,
                            color: AppColors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  16.hb,
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.black.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(8.0.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily summary',
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.black),
                          ),
                          15.hb,
                          Text(
                            currentWeather['weather'][0]['description'],
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.w300),
                          ),
                        ],
                      ),
                    ),
                  ),
                  24.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Weekly Forecast',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ExtraWidget(
                                  cityId: cityData['id'],
                                ),
                              ));
                        },
                        child: CircleAvatar(
                          backgroundColor: AppColors.primaryColor,
                          radius: 12.r,
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            size: 16.r,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: weeklyForecast.map((forecast) {
                        final date =
                            DateTime.parse(forecast['dt_txt']).toLocal();
                        final formattedDate = DateFormat('dd MMM').format(date);
                        return _buildWeeklyForecastCard(
                          context: context,
                          cityData: cityData,
                          weather: forecast['weather'][0]['main'],
                          imageUrl:
                              "${ApiUrl.openWeatherIconUrl + forecast['weather'][0]['icon']}@2x.png",
                          temp: '${forecast['main']['temp'].round()}°C',
                          date: formattedDate,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWeeklyForecastCard(
      {required String date,
      required String temp,
      required String imageUrl,
      required Map<String, dynamic> cityData,
      BuildContext? context,
      required String weather}) {
    return InkWell(
      onTap: () async {
        Navigator.push(
            context!,
            MaterialPageRoute(
              builder: (context) => ExtraWidget(
                cityId: cityData['id'],
              ),
            ));
      },
      child: Container(
        margin: EdgeInsets.only(right: 8.w),
        height: 88.h,
        width: 79.w,
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    temp,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                      color: AppColors.white,
                    ),
                  ),
                  CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    height: 20.r,
                    width: 20.r,
                    progressIndicatorBuilder: (context, url, progress) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade100,
                        highlightColor: Colors.grey.shade300,
                        child: Container(
                          height: 50.r,
                          width: 50.r,
                          color: AppColors.darkGrey,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Text(
              weather,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.white,
              ),
            ),
            Text(
              date,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
