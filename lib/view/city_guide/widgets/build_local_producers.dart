import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ir_mobile_app/api_model_classes/local_service_place_model.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/available_activities_cities.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/build_point_of_service_cities.dart';
import '../../../api/api_url.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/shimmer_effect.dart';
import '../../../providers/cities_provider/cities_provider.dart';
import '../../../providers/city_guide/interactive_map_of_quebec/place_detail_provider.dart';
import '../../../providers/community_filter_provider/community_filter_provider.dart';
import '../../../providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';
import '../../quebec_information/views/climate/widgets/weather_select_city_widget.dart';
import '../views/points_of_service/widget/available_activity_place_detail_screen.dart';

final producersProvider =
    FutureProvider.family<LocalServicePlaceModel?, String>(
        (ref, cityName) async {
  const String query =
      "fruit+vegetable+market+or+farmers+market+or+organic+produce";

  final String endpoint = cityName.isNotEmpty && cityName != "null"
      ? "https://maps.googleapis.com/maps/api/place/textsearch/json"
          "?query=$query+in+$cityName"
          "&key=${ApiUrl.googleApiKey}"
      : "https://maps.googleapis.com/maps/api/place/nearbysearch/json"
          "?location=$currentLat,$currentLng&radius=5000&type=store"
          "&keyword=$query"
          "&key=${ApiUrl.googleApiKey}";

  try {
    final response = await Dio().get(endpoint);

    if (response.statusCode == 200) {
      if (response.data['results'] != null &&
          response.data['results'].isNotEmpty) {
        return LocalServicePlaceModel.fromJson(response.data);
      } else {
        throw Exception("No places found for local producers.");
      }
    } else {
      throw Exception("Failed to load data: ${response.statusCode}");
    }
  } catch (e) {
    throw Exception("Error fetching data: $e");
  }
});

class BuildLocalProducers extends ConsumerWidget {
  const BuildLocalProducers({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cityName = ref.watch(selectedCityGuideHomeProvider);
    final producers = ref.watch(producersProvider("$cityName"));
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Local producers',
              style: TextStyle(
                fontSize: 18.sp,
                color: AppColors.primaryColorTemp,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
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
                    return  AvailableActivitiesCitiesWidget(
                      isStatistics: false,
                      isCityGuidHome: true,
                      isTrending: false,
                      isSchool: false,
                    );
                  },
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 12.r,
                    backgroundColor: const Color(0xFFE7EFFF),
                    child: Image.asset(
                      Images.locationFillIcon,
                      height: 12.h,
                      width: 12.w,
                      color: AppColors.primaryColorTemp.withOpacity(0.6),
                    ),
                  ),
                  5.wb,
                  Text(
                    cityName ?? 'Select City',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF5F6368),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    size: 30.w,
                    color: const Color(0xFF5F6368),
                  )
                ],
              ),
            )
          ],
        ),
        25.hb,
        SizedBox(
          height: 120.h, // Adjust height as per your requirement
          child: producers.when(
              data: (placeDetail) => PageView.builder(
                    // padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: placeDetail!.results!.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () async {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) {
                              return AlertDialog(
                                  backgroundColor: Colors.transparent,
                                  content: Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryColorTemp,
                                    ),
                                  ));
                            },
                          );

                          try {
                            final placeDetails = await fetchPlaceDetails(
                                placeDetail.results![index].placeId ?? '',
                                ApiUrl.googleApiKey);
                            if (context.mounted) {
                              Navigator.pop(context); // Close loading dialog

                              if (placeDetails != null) {
                                ref
                                    .watch(
                                        currentTraditionPageProvider.notifier)
                                    .state = 0;
                                Navigator.pushNamed(
                                  context,
                                  AvailableActivityPlaceDetailScreen.route,
                                  arguments: {
                                    "place": placeDetails,
                                    "place_icon": null,
                                    "place_type": "Local Producer",
                                  },
                                );
                              } else {
                                Fluttertoast.showToast(msg: "No details found");
                              }
                            }
                          } catch (e) {
                            if (context.mounted) {
                              Navigator.pop(context); // Close loading dialog
                              Fluttertoast.showToast(
                                  msg: "Error fetching details");
                            }
                          }
                        },
                        child: SizedBox(
                          height: 120.h,
                          width: 350.w,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              placeDetail.results![index].photos != null &&
                                      placeDetail
                                          .results![index].photos!.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(10.r),
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            'https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photoreference=${placeDetail.results![index].photos![0].photoReference}&key=${ApiUrl.googleApiKey}',
                                        fit: BoxFit.cover,
                                        height: 120.h,
                                        width: 130.w,
                                        progressIndicatorBuilder: (_, __, ___) {
                                          return ShimmerEffect(
                                            child: Container(
                                              color: Colors.yellow,
                                              height: 120.h,
                                              width: 130.w,
                                            ),
                                          );
                                        },
                                        errorWidget: (_, __, ___) {
                                          return Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey,
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                            height: 120.h,
                                            width: 130.w,
                                            child: const Icon(Icons.error),
                                          );
                                        },
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(10.r),
                                      child: Image.asset(
                                        Images.placeHolder,
                                        height: 120.h,
                                        width: 130.w,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                              10.wb,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      placeDetail.results![index].name!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: AppColors.primaryColorTemp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    8.hb,
                                    Expanded(
                                      child: Text(
                                        placeDetail.results![index].vicinity ??
                                            '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: const Color(0xFF5F6368),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    placeDetail.results![index].openingHours !=
                                            null
                                        ? Container(
                                            height: 24.h,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                              vertical: 4.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: placeDetail.results![index]
                                                      .openingHours!.openNow!
                                                  ? AppColors.green
                                                  : AppColors.red,
                                              borderRadius:
                                                  BorderRadius.circular(100.r),
                                            ),
                                            child: Text(
                                              placeDetail.results![index]
                                                      .openingHours!.openNow!
                                                  ? "Open"
                                                  : "Close",
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          )
                                        : const SizedBox(),
                                    10.wb,
                                    cityName != null && cityName.isNotEmpty
                                        ? Row(
                                            children: [
                                              Image.asset(
                                                Images.liveLocationCircleIcon,
                                                height: 28.h,
                                                width: 28.w,
                                              ),
                                              5.wb,
                                              Text(
                                                cityName,
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  color:
                                                      const Color(0xFF0265CB),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          )
                                        : const SizedBox()
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) {
                return Center(child: Text("Error: $error"));
              }),
        ),
      ],
    );
  }
}
