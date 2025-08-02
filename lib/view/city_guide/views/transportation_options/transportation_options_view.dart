import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/free_legal_aid/widgets/select_city_widget.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../providers/city_guide/transportation/transportation_provider.dart';
import '../points_of_service/widget/available_activity_place_detail_screen.dart';

class TransportationOptionsView extends ConsumerWidget {
  TransportationOptionsView({super.key});

  static String route = "TransportationOptionsView";
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final transportationList = ref.watch(cityGuideTransportationListProvider(
        selectedCity != null ? selectedCity.id! : 0));
    final selectedPrice = ref.watch(selectedPriceRangeProvider);
    final searchQuery = ref.watch(searchQueryTransportProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              8.hb,
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                    alignment: Alignment.centerLeft,
                    height: 24.h,
                    width: 24.w,
                    child: Image.asset(
                      Images.backIconImg,
                      height: 18.h,
                      width: 18.h,
                    )),
              ),
              8.hb,
              Text(
                'Transportation Options',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp,
                  color: AppColors.textLightBlackColor.withOpacity(0.8),
                ),
              ),
              8.hb,
              Padding(
                padding: const EdgeInsets.all(2.0),
                child: InkWell(
                  onTap: () {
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
                        return const SelectCityWidget();
                      },
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        selectedCity != null ? selectedCity.name! : "All",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primaryColorTemp,
                        ),
                      ),
                      4.wb,
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 28.r,
                      )
                    ],
                  ),
                ),
              ),
              8.hb,
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30.0),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: TextFormField(
                        controller: searchController,
                        onChanged: (value) {
                          ref
                              .watch(searchQueryTransportProvider.notifier)
                              .state = value;
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey,
                            size: 20.sp,
                          ),
                          hintText: 'Find transportation',
                          hintStyle: TextStyle(
                              color:
                                  AppColors.primaryColorTemp.withOpacity(0.6),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400),
                          border: InputBorder.none, // Adjust for alignment
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.0.sp),
                  Transform.scale(
                    scale: 1.4,
                    child: PopupMenuButton<String>(
                      onOpened: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      icon: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: ImageDisplayWidget(
                          imagePath: Images.filterIconWithRoundContainer,
                        ),
                      ),
                      onSelected: (String choice) {
                        ref.read(selectedPriceRangeProvider.notifier).state =
                            choice;
                      },
                      itemBuilder: (BuildContext context) {
                        return [
                          // Title and Close Icon Row
                          PopupMenuItem<String>(
                            enabled: false, // Disable click for the title row
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Price range',
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      color: const Color(0xFF2B2B2C)),
                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    height: 24.r,
                                    width: 24.r,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: const Color(0xFFC8C8C9))),
                                    child: Icon(
                                      Icons.close,
                                      size: 12.w,
                                      color: const Color(0xFF717273),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),

                          ...MenuItems.choices.map((String choice) {
                            return PopupMenuItem<String>(
                              value: choice,
                              child: Text(
                                choice,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.primaryColorTemp,
                                ),
                              ),
                            );
                          }),
                        ];
                      },
                    ),
                  ),
                ],
              ),
              20.hb,
              if (selectedPrice != null)
                Column(
                  children: [
                    Text(
                      "Filter: $selectedPrice",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textLightBlackColor.withOpacity(0.8),
                        letterSpacing: 0.2,
                      ),
                    ),
                    20.hb,
                  ],
                ),
              transportationList.when(
                data: (data) {
                  // Apply search filter
                  final filteredData = data.where((transportation) {
                    final title = transportation.title?.toLowerCase() ?? "";
                    return title.contains(searchQuery.toLowerCase());
                  }).toList();
                  // Check if the list is empty
                  if (filteredData.isEmpty) {
                    return Center(
                      child: Text(
                        "No transportation options available",
                        style: TextStyle(fontSize: 16.sp),
                      ),
                    );
                  }

                  return Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Available transportation",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textLightBlackColor
                                    .withOpacity(0.8),
                                letterSpacing: 0.2,
                              ),
                            ),
                            Text(
                              "${filteredData.length} found",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textLightBlackColor
                                    .withOpacity(0.6),
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                        20.hb,
                        Expanded(
                          // Ensure you're returning a Widget
                          child: ListView.builder(
                            itemCount: filteredData.length,
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              final transportation = filteredData[index];

                              return Padding(
                                padding: EdgeInsets.only(bottom: 14.h),
                                child: Container(
                                  padding: EdgeInsets.all(12.r),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.black.withOpacity(0.1)),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(100.r),
                                        child: SizedBox(
                                          height: 80.r,
                                          width: 80.r,
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                transportation.imagePath ?? '',
                                            fit: BoxFit.fill,
                                            errorWidget: (_, __, ___) =>
                                                const Icon(Icons.error),
                                          ),
                                        ),
                                      ),
                                      20.wb,
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              transportation.title ?? "Unknown",
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w400,
                                                color:
                                                    AppColors.primaryColorTemp,
                                                letterSpacing: 0.2,
                                              ),
                                            ),
                                            4.hb,
                                            Text(
                                              transportation.type ?? "Unknown",
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w400,
                                                color: AppColors
                                                    .textLightBlackColor
                                                    .withOpacity(0.6),
                                              ),
                                            ),
                                            8.hb,
                                            Row(
                                              children: [
                                                Text(
                                                  "To Price :",
                                                  style: TextStyle(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors
                                                        .textLightBlackColor,
                                                  ),
                                                ),
                                                10.wb,
                                                Text(
                                                  "\$${transportation.toPrice ?? 'N/A'}",
                                                  style: TextStyle(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors
                                                        .textLightBlackColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            16.hb,
                                            AppFilledButton(
                                              textSize: 14.sp,
                                              height: 30.h,
                                              onTap: () {
                                                showModalBottomSheet(
                                                  scrollControlDisabledMaxHeightRatio:
                                                      0.8,
                                                  context: context,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topLeft:
                                                          Radius.circular(16.r),
                                                      topRight:
                                                          Radius.circular(16.r),
                                                    ),
                                                  ),
                                                  builder: (context) {
                                                    return TransportationDetailWidget(
                                                      imagePath: transportation
                                                          .imagePath,
                                                      title:
                                                          transportation.title!,
                                                      type:
                                                          transportation.type!,
                                                      location: transportation
                                                          .location,
                                                      phone: transportation
                                                          .contactNo,
                                                      website: transportation
                                                          .websiteUrl,
                                                    );
                                                  },
                                                );
                                              },
                                              title: 'View details',
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
                loading: () => Shimmer.fromColors(
                  baseColor: Colors.grey.shade100,
                  highlightColor: Colors.grey.shade300,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8.0.w),
                            child: Row(
                              children: [
                                Container(
                                  height: 90.h,
                                  width: 90.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.darkGrey,
                                  ),
                                ),
                                10.wb,
                                Expanded(
                                  child: Container(
                                    height: 90.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: AppColors.darkGrey,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                error: (error, stack) => Center(
                  // Ensure the error case is handled
                  child: Text(
                    "An error occurred: $error",
                    style: TextStyle(fontSize: 16.sp, color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TransportationDetailWidget extends ConsumerStatefulWidget {
  TransportationDetailWidget(
      {super.key,
      this.imagePath,
      this.title,
      this.type,
      this.location,
      this.website,
      this.phone});

  String? imagePath;
  String? title;
  String? type;
  String? location;
  String? phone;
  String? website;

  @override
  ConsumerState<TransportationDetailWidget> createState() =>
      _TransportationDetailWidgetState();
}

class _TransportationDetailWidgetState
    extends ConsumerState<TransportationDetailWidget> {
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
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      ref.read(locationProvider.notifier).resetLocation(); // Reset the provider
      if (widget.location != null && widget.location!.isNotEmpty) {
        getLatLngFromAddress(widget.location!, ref);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final locationState = ref.watch(locationProvider);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.hb,
          Container(
            height: 180.h,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: CachedNetworkImage(
                imageUrl: widget.imagePath!,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) {
                  return const Icon(Icons.error);
                },
              ),
            ),
          ),
          12.hb,
          Text(
            widget.title ?? '',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.textLightBlackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          14.hb,
          Text(
            widget.type ?? '',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textLightBlackColor.withOpacity(0.6),
              fontWeight: FontWeight.w400,
            ),
          ),
          14.hb,
          Row(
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
                    RichText(
                      text: TextSpan(
                        text: '12.9 ',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 16.sp),
                        children: <TextSpan>[
                          TextSpan(
                              text: 'km away',
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF5F6368),
                                  fontSize: 14.sp)),
                        ],
                      ),
                    ),
                    8.hb,
                    InkWell(
                      onTap: () async {
                        final Uri googleMapsUri = Uri.parse(
                            "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(widget.location??'')}");
                        final Uri appleMapsUri = Uri.parse(
                            "http://maps.apple.com/?q=${Uri.encodeComponent(widget.location ?? "")}");

                        if (await canLaunchUrl(googleMapsUri)) {
                          await launchUrl(googleMapsUri,
                              mode: LaunchMode.externalApplication);
                        } else if (await canLaunchUrl(appleMapsUri)) {
                          await launchUrl(appleMapsUri,
                              mode: LaunchMode.externalApplication);
                        } else {
                          throw "Could not launch maps";
                        }
                      },
                      child: Text(
                        widget.location ?? '',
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
              InkWell(
                onTap: () async {
                  final Uri googleMapsUri = Uri.parse(
                      "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(widget.location ?? "")}");
                  final Uri appleMapsUri = Uri.parse(
                      "http://maps.apple.com/?q=${Uri.encodeComponent(widget.location ?? "")}");

                  if (await canLaunchUrl(googleMapsUri)) {
                    await launchUrl(googleMapsUri,
                        mode: LaunchMode.externalApplication);
                  } else if (await canLaunchUrl(appleMapsUri)) {
                    await launchUrl(appleMapsUri,
                        mode: LaunchMode.externalApplication);
                  } else {
                    throw "Could not launch maps";
                  }
                },
                child: SizedBox(
                  height: 100.h,
                  width: 100.w,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: locationState.latitude != null
                          ? GoogleMap(
                              initialCameraPosition: CameraPosition(
                                target: LatLng(locationState.latitude!,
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
                              onMapCreated: (GoogleMapController controller) {
                                mapController = controller;
                              },
                            )
                          : const SizedBox()),
                ),
              ),
            ],
          ),
          12.hb,
          InkWell(
            onTap: () async {
              final Uri phoneUri = Uri.parse("tel:${widget.phone ?? ''}");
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
            child: Row(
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
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 40.w),
            child: InkWell(
              onTap: () async {
                final Uri phoneUri = Uri.parse("tel:${widget.phone ?? ''}");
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
                widget.phone ?? '',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textLightBlackColor,
                ),
              ),
            ),
          ),
          12.hb,
          20.hb,
          Text(
            'About',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.textLightBlackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          12.hb,
          Text(
            'The network guide (timetables and maps) is available free of charge in all metro stations and at the main stops.',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textLightBlackColor,
            ),
          ),
        ],
      ),
    );
  }
}



class MenuItems {
  static const String free = 'Free';
  static const String price1 = '\$0 - \$50';
  static const String price2 = '\$50 - \$100';
  static const String price3 = '\$100 - \$200';
  static const String price4 = '\$200+';
  static const String price5 = 'Clear';

  static const List<String> choices = <String>[
    free,
    price1,
    price2,
    price3,
    price4,
    price5
  ];
}
