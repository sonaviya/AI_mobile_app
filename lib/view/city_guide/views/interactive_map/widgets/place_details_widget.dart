import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/rating_bar.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/shimmer_effect.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/models/place/place.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../api_model_classes/PlaceDetailModel.dart';
import '../../../../../providers/city_guide/interactive_map_of_quebec/place_detail_provider.dart';
import '../../points_of_service/widget/available_activity_place_detail_screen.dart';

class PlaceDetailsWidget extends ConsumerWidget {
  final String? placeId;
  final String? apiKey;
  final PlaceModel? placeTemp;
  String? city;
  String? country;

  PlaceDetailsWidget(
      {this.placeId,
      this.apiKey,
      this.placeTemp,
      this.country,
      this.city,
      super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placeDetailsAsync = ref.watch(placeDetailsProvider(placeId!));
    return placeDetailsAsync.when(
      data: (place) {
        List<String> weekdayText = List<String>.from(
            place!.result!.openingHours != null
                ? place.result!.openingHours!.weekdayText!
                : []);
        String todayHours = getClosingTime(weekdayText);
        extractCityAndCountry(place.result!.addressComponents);
        return SingleChildScrollView(
          child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.only(
                  top: 18.h,
                  left: 14.w,
                  right: 14.w,
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(21.r),
                      child: place.result!.photos!.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl:
                                  'https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photoreference=${place.result!.photos!.first.photoReference!}&key=${apiKey!}',
                              fit: BoxFit.cover,
                              height: 140.h,
                              width: double.infinity,
                              progressIndicatorBuilder: (_, __, ___) {
                                return ShimmerEffect(
                                  child: Container(
                                    color: Colors.black,
                                    height: 180.h,
                                    width: 343.w,
                                  ),
                                );
                              },
                              errorWidget: (_, __, ___) {
                                return SizedBox(
                                  height: 180.h,
                                  width: 343.w,
                                  child: const Icon(Icons.error),
                                );
                              },
                            )
                          : Image.asset(Images.placeHolder,
                              height: 180.h, width: double.infinity),
                    ),
                    16.hb,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              place.result!.name ?? 'Unknown Place',
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: const Color(0xFF0D1F51),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        10.hb,
                        Row(
                          children: [
                            Image.asset(
                              Images.liveLocationCircleIcon,
                              height: 28.h,
                              width: 28.w,
                            ),
                            6.wb,
                            Text(
                              '$city, $country',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF0265CB),
                              ),
                            ),
                          ],
                        ),
                        10.hb,
                        Row(
                          children: [
                            Text(
                              '${place.result!.rating ?? 0.0}',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF0D1F51),
                              ),
                            ),
                            4.wb,
                            RatingBarWidget(
                                rating: place.result!.rating ?? 0.0),
                            4.wb,
                            Text(
                              '(${place.result!.userRatingsTotal} reviews)',
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF5F6368)),
                            ),
                          ],
                        ),
                        10.hb,
                        Text(
                          todayHours,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFF000000),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        10.hb,
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AppOutlinedButton(
                            textSize: 14.sp,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AvailableActivityPlaceDetailScreen.route,
                                arguments: {
                                  "place": place,
                                  "place_icon": placeTemp!.icon,
                                  "place_type": placeTemp!.type,
                                },
                              );
                            },
                            title: 'View Details',
                            radius: 100.r,
                            color: const Color(0xFF001E75),
                            height: 42.h,
                          ),
                        ),
                        10.wb,
                        Expanded(
                          child: AppFilledButton(
                            textSize: 14.sp,

                            onTap: () async {
                              final String googleMapsUrl =
                                  "https://www.google.com/maps/dir/?api=1&destination=${place.result!.geometry!.location!.lat},${place.result!.geometry!.location!.lng}";
                              final String appleMapsUrl =
                                  "https://maps.apple.com/?daddr=${place.result!.geometry!.location!.lat},${place.result!.geometry!.location!.lng}";

                              if (await canLaunchUrl(
                                  Uri.parse(googleMapsUrl))) {
                                await launchUrl(Uri.parse(googleMapsUrl),
                                    mode: LaunchMode.externalApplication);
                              } else if (await canLaunchUrl(
                                  Uri.parse(appleMapsUrl))) {
                                await launchUrl(Uri.parse(appleMapsUrl),
                                    mode: LaunchMode.externalApplication);
                              } else {
                                throw "Could not launch maps";
                              }
                            },
                            color: const Color(0xFF001E75),
                            title: 'Direct me here',
                            // width: 164,
                            radius: 100,
                            height: 50.h,
                          ),
                        ),
                      ],
                    ),
                    16.hb,
                  ],
                ),
              )),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text('Error: $error')),
    );
  }

  String getTodayHours(List<String> weekdayText) {
    String today = DateFormat('EEEE')
        .format(DateTime.now()); // Get today's day (e.g., Monday)

    for (String dayEntry in weekdayText) {
      if (dayEntry.startsWith(today)) {
        return dayEntry; // Return the matching day's hours
      }
    }
    return 'Hours not available';
  }

  String getClosingTime(List<String> weekdayText) {
    int todayIndex = DateTime.now().weekday - 1; // 0 = Monday, 6 = Sunday

    if (weekdayText.isEmpty ||
        todayIndex < 0 ||
        todayIndex >= weekdayText.length) {
      return "Closed today"; // Handle empty or out-of-range list
    }

    String todayHours = weekdayText[todayIndex];

    if (todayHours.contains("Open 24 hours")) {
      return "Open 24 hours"; // Handle 24-hour open places
    }

    if (todayHours.contains("Closed")) {
      return "Closed today"; // Handle closed places
    }

    List<String> parts = todayHours.split(": "); // Split at first colon
    if (parts.length < 2) return "Closed today"; // Handle unexpected format

    String hours = parts[1]; // Extract "9:00 AM – 10:00 PM"
    List<String> times = hours.split("–"); // Split start and end time

    if (times.length < 2) {
      return "Closed today"; // Ensure both open and close times exist
    }

    return "Open until ${times[1].trim()}";
  }

  String getAddressComponent(List<AddressComponent>? components, String type) {
    if (components == null) return '';

    for (var component in components) {
      if (component.types!.contains(type)) {
        return component.longName!;
      }
    }
    return '';
  }

  void extractCityAndCountry(List<AddressComponent>? addressComponents) {
    city = getAddressComponent(addressComponents, 'locality'); // City
    country = getAddressComponent(addressComponents, 'country'); // Country

    if (kDebugMode) {
      print('City: $city');
      print('Country: $country');
    }
  }
}
