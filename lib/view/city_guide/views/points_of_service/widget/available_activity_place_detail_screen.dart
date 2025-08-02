import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/rating_bar.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../api/api_url.dart';
import '../../../../../api_model_classes/PlaceDetailModel.dart';
import '../../../../../component_library/custom_widgets/progress_indicator.dart';
import '../../../../../component_library/custom_widgets/shimmer_effect.dart';
import '../../../../../providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';
import '../../review_list/widgets/reviews_list.dart';
import 'full_image_display_screen.dart';

class AvailableActivityPlaceDetailScreen extends ConsumerStatefulWidget {
  const AvailableActivityPlaceDetailScreen({super.key});

  static String route = "AvailableActivityPlaceDetailScreen";

  @override
  ConsumerState<AvailableActivityPlaceDetailScreen> createState() =>
      _AvailableActivityPlaceDetailScreenState();
}

class _AvailableActivityPlaceDetailScreenState
    extends ConsumerState<AvailableActivityPlaceDetailScreen> {
  GoogleMapController? mapController;

  Future<void> getLatLngFromAddress(String address, WidgetRef ref) async {
    try {
      List<geocoding.Location> locations =
          await geocoding.locationFromAddress(address);

      if (locations.isNotEmpty) {
        final latitude = locations[0].latitude;
        final longitude = locations[0].longitude;

        // Update the state with Riverpod
        ref.read(locationProvider.notifier).setLocation(latitude, longitude);
      } else {
        if (kDebugMode) {
          print("Address could not be geocoded.");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error geocoding address: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final placeDetail =
        args["place"] as PlaceDetailModel; // Extract place details
    getLatLngFromAddress(placeDetail.result!.formattedAddress ?? '', ref);
    final locationState = ref.watch(locationProvider);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image Section
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Stack(
                children: [
                  SizedBox(
                    height: 250.h,
                    child: placeDetail.result!.photos!.isEmpty
                        ? Center(
                            child: Container(
                              height: 250.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.1),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.error_outline,
                                  size: 30.w,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          )
                        : PageView.builder(
                            itemCount: placeDetail.result!.photos!.length,
                            onPageChanged: (index) {
                              ref
                                  .read(currentTraditionPageProvider.notifier)
                                  .state = index;
                            },
                            itemBuilder: (context, index) {
                              final image = placeDetail.result!.photos![index];
                              return placeDetail.result!.photos!.isNotEmpty
                                  ? InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                FullScreenImagePage(
                                              images:
                                                  placeDetail.result!.photos!,
                                              initialIndex: index,
                                            ),
                                          ),
                                        );
                                      },
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            '${ApiUrl.googleMapImageUrl}${image.photoReference!}&key=${ApiUrl.googleApiKey}',
                                        fit: BoxFit.cover,
                                        height: 250.h,
                                        width: double.infinity,
                                        progressIndicatorBuilder: (_, __, ___) {
                                          return ShimmerEffect(
                                            child: Container(
                                              color: Colors.yellow,
                                              height: 250.h,
                                              width: 343.w,
                                            ),
                                          );
                                        },
                                        errorWidget: (_, __, ___) {
                                          return Container(
                                            color: Colors.green,
                                            height: 250.h,
                                            width: 343.w,
                                            child: const Icon(Icons.error),
                                          );
                                        },
                                      ),
                                    )
                                  : Container(
                                      color: Colors.red,
                                      child: Image.asset(
                                        Images.placeHolder,
                                        height: 250.h,
                                        width: double.infinity,
                                        fit: BoxFit.fill,
                                      ),
                                    );
                            },
                          ),
                  ),
                  if (placeDetail.result!.photos!.isNotEmpty)
                    Positioned(
                      top: 160.h,
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 35.h),
                          child: PageIndicator(
                            blurryColor: Colors.transparent,
                            current: ref.watch(currentTraditionPageProvider),
                            color: const Color(0xFF0265CB),
                            count: placeDetail.result!.photos!.length,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Positioned(
                top: 10.h,
                left: 16.w,
                right: 16.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 20.r,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.bookmark_add_outlined,
                          size: 20.r,
                          color: Colors.white,
                        ),
                        18.wb,
                        Icon(
                          Icons.share,
                          size: 20.r,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ],
                )),
            // Expanded Container Section
            Positioned(
              top: 200.h,
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.0.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.r),
                    topRight: Radius.circular(30.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      placeDetail.result!.name ?? '',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColorTemp,
                      ),
                    ),
                    placeDetail.result!.rating != null
                        ? Row(
                            children: [
                              Text(
                                placeDetail.result!.rating.toString(),
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryColorTemp,
                                ),
                              ),
                              RatingBarWidget(
                                rating: placeDetail.result!.rating ?? 0,
                              ),
                              Text(
                                placeDetail.result!.userRatingsTotal != 0 &&
                                        placeDetail.result!.userRatingsTotal !=
                                            null
                                    ? ' (${placeDetail.result!.userRatingsTotal} reviews)'
                                    : "",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF5F6368),
                                ),
                              ),
                            ],
                          )
                        : const SizedBox(),
                    10.hb,
                    placeDetail.result!.formattedAddress != null
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Location',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: AppColors.textLightBlackColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    8.hb,
                                    InkWell(
                                      onTap: () async {
                                        final Uri googleMapsUri = Uri.parse(
                                            "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(placeDetail.result!.formattedAddress ?? "")}");
                                        final Uri appleMapsUri = Uri.parse(
                                            "http://maps.apple.com/?q=${Uri.encodeComponent(placeDetail.result!.formattedAddress ?? "")}");

                                        if (await canLaunchUrl(googleMapsUri)) {
                                          await launchUrl(googleMapsUri,
                                              mode: LaunchMode
                                                  .externalApplication);
                                        } else if (await canLaunchUrl(
                                            appleMapsUri)) {
                                          await launchUrl(appleMapsUri,
                                              mode: LaunchMode
                                                  .externalApplication);
                                        } else {
                                          throw "Could not launch maps";
                                        }
                                      },
                                      child: Text(
                                        placeDetail.result!.formattedAddress ??
                                            '',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: const Color(0xFF0095FF),
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 100.h,
                                width: 100.w,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10.r),
                                    child: locationState.latitude != null
                                        ? GoogleMap(
                                            initialCameraPosition:
                                                CameraPosition(
                                              target: LatLng(
                                                  locationState.latitude!,
                                                  locationState.longitude!),
                                              zoom: 14.0,
                                            ),
                                            markers: locationState.markers,
                                            zoomControlsEnabled: false,
                                            // This hides the zoom in/out buttons
                                            myLocationEnabled: true,
                                            // Enable user's location if needed
                                            myLocationButtonEnabled: false,
                                            // Hide the location button if needed
                                            onMapCreated: (GoogleMapController
                                                controller) {
                                              mapController = controller;
                                            },
                                          )
                                        : const SizedBox()),
                              ),
                            ],
                          )
                        : const SizedBox(),
                    20.hb,
                    Expanded(
                      child: DefaultTabController(
                        length: 3,
                        child: Column(
                          children: [
                            TabBar(
                              labelColor: Colors.white,
                              unselectedLabelColor: Colors.black,
                              indicatorSize: TabBarIndicatorSize.tab,
                              indicator: BoxDecoration(
                                color: const Color(0xFF001E75),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              tabs: const [
                                Tab(text: 'About'),
                                Tab(text: 'Open Hours'),
                                Tab(text: 'Reviews'),
                              ],
                            ),
                            10.hb,
                            Expanded(
                              child: TabBarView(
                                children: [
                                  _aboutSection(
                                      placeDetail.result!.editorialSummary !=
                                              null
                                          ? placeDetail.result!
                                                  .editorialSummary!.overview ??
                                              ''
                                          : '',
                                      placeDetail.result!.formattedPhoneNumber,
                                      placeDetail.result!.website),
                                  _openHoursSection(
                                      placeDetail.result!.openingHours != null
                                          ? placeDetail.result!.openingHours!
                                                  .weekdayText ??
                                              []
                                          : []),
                                  SingleChildScrollView(
                                      child: _reviewsSection(
                                          placeDetail.result!.reviews!)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aboutSection(name, phone, website) {
    return Padding(
      padding: EdgeInsets.all(10.0.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          phone != null && phone.isNotEmpty
              ? Row(
                  children: [
                    Image.asset(
                      Images.mobileCircleIcon,
                      height: 36.r,
                      width: 36.r,
                    ),
                    4.wb,
                    Text(
                      'Phone number',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xFF8A8A8A),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                )
              : const SizedBox(),
          phone != null && phone.isNotEmpty
              ? Padding(
                  padding: EdgeInsets.only(left: 40.w),
                  child: InkWell(
                    onTap: () async {
                      final Uri phoneUri = Uri.parse("tel:${phone ?? ''}");
                      if (await canLaunchUrl(phoneUri)) {
                        await launchUrl(phoneUri);
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Could not launch phone dialer")),
                          );
                        }
                      }
                    },
                    child: Text(
                      phone ?? '',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textLightBlackColor,
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
          15.hb,
          website != null && website.isNotEmpty
              ? InkWell(
                  onTap: () async {
                    final Uri url = Uri.parse(website ?? "");

                    if (!await launchUrl(url,
                        mode: LaunchMode.externalApplication)) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Could not launch the website")),
                        );
                      }
                    }
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        Images.linkImg,
                        height: 36.r,
                        width: 36.r,
                      ),
                      4.wb,
                      Text(
                        'Website',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF8A8A8A),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox(),
          website != null && website.isNotEmpty
              ? Padding(
                  padding: EdgeInsets.only(left: 40.w),
                  child: InkWell(
                    onTap: () async {
                      final Uri url = Uri.parse(website ?? "");

                      if (!await launchUrl(url,
                          mode: LaunchMode.externalApplication)) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Could not launch the website")),
                          );
                        }
                      }
                    },
                    child: Text(
                      website,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0095FF),
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
          15.hb,
          Center(
            child: Text(
              name ?? '',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryColorTemp),
            ),
          ),
          15.hb,
          (name == null || name.isEmpty || name == '' || name == 'null') &&
                  (phone == null ||
                      phone.isEmpty ||
                      phone == '' ||
                      phone == 'null') &&
                  (website == null ||
                      website.isEmpty ||
                      website == '' ||
                      website == 'null')
              ? Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Center(
                    child: Text(
                      'About not available',
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColorTemp),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget _openHoursSection(List<String> openHours) {
    // We will group the open hours by weekdays and weekends
    List<String> weekdays = [];
    List<String> weekend = [];

    for (var day in openHours) {
      if (day.startsWith('Monday') ||
          day.startsWith('Tuesday') ||
          day.startsWith('Wednesday') ||
          day.startsWith('Thursday') ||
          day.startsWith('Friday')) {
        weekdays.add(day);
      } else if (day.startsWith('Saturday') || day.startsWith('Sunday')) {
        weekend.add(day);
      }
    }

    return openHours.isNotEmpty
        ? Padding(
            padding: EdgeInsets.all(10.0.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monday - Friday:',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColorTemp,
                  ),
                ),
                for (var day in weekdays)
                  Text(
                    day,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF5F6368),
                    ),
                  ),
                10.hb,
                // Display weekend
                Text(
                  'Saturday - Sunday:',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColorTemp,
                  ),
                ),
                for (var day in weekend)
                  Text(
                    day,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF5F6368),
                    ),
                  ),
              ],
            ),
          )
        : SizedBox(
            child: Center(
              child: Text(
                "Open hours not available",
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primaryColorTemp),
              ),
            ),
          );
  }

  Widget _reviewsSection(List<Review> review) {
    return review.isNotEmpty
        ? ReviewsList(reviews: review)
        : SizedBox(
            child: SizedBox(
              child: Padding(
                padding: EdgeInsets.all(100.w),
                child: Text(
                  "Review not available",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColorTemp),
                ),
              ),
            ),
          );
  }
}

final locationProvider =
    StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  return LocationNotifier();
});

class LocationState {
  final double? latitude;
  final double? longitude;
  final Set<Marker> markers;

  LocationState({this.latitude, this.longitude, this.markers = const {}});
}

class LocationNotifier extends StateNotifier<LocationState> {
  LocationNotifier() : super(LocationState());

  void setLocation(double? latitude, double? longitude) {
    state = LocationState(
      latitude: latitude,
      longitude: longitude,
      markers: {
        Marker(
          markerId: const MarkerId("place_marker"),
          position: LatLng(latitude ?? 0.0, longitude ?? 0.0),
          infoWindow: const InfoWindow(title: "Place Location"),
        ),
      },
    );
  }

  void resetLocation() {
    state = LocationState();
  }
}
