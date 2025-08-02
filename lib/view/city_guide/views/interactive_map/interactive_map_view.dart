import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ir_mobile_app/api/api_url.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/models/place/place.dart';
import 'package:ir_mobile_app/providers/interactive_map_options_provider/interactive_map_options_provider.dart';
import 'package:ir_mobile_app/view/city_guide/views/interactive_map/widgets/filter_widget.dart';
import 'package:ir_mobile_app/view/city_guide/views/interactive_map/widgets/inter_active_map_card.dart';
import 'package:ir_mobile_app/view/city_guide/views/interactive_map/widgets/place_details_widget.dart';
import '../../../../api_model_classes/PlaceModelTemp.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import '../../../../providers/city_guide/interactive_map_of_quebec/places_provider.dart';

class InteractiveMapView extends ConsumerStatefulWidget {
  const InteractiveMapView({super.key});

  static String route = "InteractiveMapView";

  @override
  ConsumerState<InteractiveMapView> createState() => _InteractiveMapViewState();
}



class _InteractiveMapViewState extends ConsumerState<InteractiveMapView> {
  late GoogleMapController mapController;

  BitmapDescriptor? icon;
  Set<Polyline> polyLines = {};

  @override
  void initState() {
    getIcons();
    super.initState();
  }

  getIcons() async {
    var icon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(25, 35)),
      Images.locationPinImg,
    );
    setState(() {
      this.icon = icon;
    });
  }

  //this is the function to load custom map style json
  void changeMapMode(GoogleMapController mapController) {
    getJsonFile("assets/map_style.json")
        .then((value) => setMapStyle(value, mapController));
  }

  //helper function
  void setMapStyle(String mapStyle, GoogleMapController mapController) {
    mapController.setMapStyle(mapStyle);
  }

  //helper function
  Future<String> getJsonFile(String path) async {
    ByteData byte = await rootBundle.load(path);
    var list = byte.buffer.asUint8List(byte.offsetInBytes, byte.lengthInBytes);
    return utf8.decode(list);
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    String? city = args?['city'];
    String? latitude = args?['latitude'];
    String? longitude = args?['longitude'];
    final selectedPlace = ref.watch(selectedPlaceProvider);
    final placesAsyncValue = ref.watch(placesApiProvider(city!));

    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          placesAsyncValue.when(
              data: (places) {
                final selectedLocation = ref.watch(selectedPlaceLatLngProvider);
                final polylineAsync = selectedLocation != null
                    ? ref.watch(polylineProvider((
                        double.parse(latitude!),
                        double.parse(longitude!),
                        selectedLocation.latitude,
                        selectedLocation.longitude
                      )))
                    : null;
                return latitude != null && longitude != null
                    ? _buildGoogleMap(
                        latitude: latitude,
                        longitude: longitude,
                        places: places,
                        selectedLocation: selectedLocation,
                        polylineAsync: polylineAsync,
                        selectedPlace: selectedPlace)
                    : const Center(child: CircularProgressIndicator());
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) {
                return Center(child: Text("Error: $error"));
              }),

          // Positioned widget should be directly inside the Stack
          Positioned(
            right: 0.w,
            top: 50.h,
            left: 0.w,
            child: _buildAppBar(),
          ),

          // Another Positioned widget
          Positioned(
              right: 0.w, bottom: 0.h, left: 0.w, child: _buildBottomPart()),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: SizedBox(
              height: 50.r,
              width: 50.w,
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 24.r,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBottomPart() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(Radius.circular(25.r)),
      ),
      height: 230.h,
      child: Builder(
        builder: (context) {
          final places = ref.watch(interactiveMapPlacesProvider);
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 3.h,
                width: 48.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFC8C8C9),
                  borderRadius: BorderRadius.circular(30.r),
                ),

              ),
              20.hb,
              CustomTextFormField(
                validator: (value) {
                  return null;
                },
                textAlign: TextAlign.start,
                focusedBorderColor: const Color(0xFFACB5BB),
                enabledBorderColor: const Color(0xFFACB5BB),
                radius: 30.r,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Image.asset(
                    Images.searchIconImg,
                    height: 16.h,
                    width: 16.w,
                  ),
                ),
                hintText: "Where are you going?",
                hintTextStyle: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF5F6368),
                  fontWeight: FontWeight.w400,
                ),
              ),
              16.hb,
              const Divider(
                color: Color(0xFFC8C8C9),
              ),
              _buildPlaceList(places, ref),
              Container(
                height: 3.h,
                width: 120.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF000000),
                  borderRadius: BorderRadius.circular(30.r),
                ),

              ),
            ],
          );
        },
      ),
    );
  }

  void _moveCameraToBounds(
      GoogleMapController controller, String latitude, String longitude) {
    double lat = double.parse(latitude);
    double lng = double.parse(longitude);

    // Approximate radius in degrees (5 km ≈ 0.045 degrees)
    double radiusDegrees = 0.045;

    LatLng southwest = LatLng(lat - radiusDegrees, lng - radiusDegrees);
    LatLng northeast = LatLng(lat + radiusDegrees, lng + radiusDegrees);

    controller.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(southwest: southwest, northeast: northeast),
      50, // Padding
    ));
  }

  // GoogleMap Widget function
  Widget _buildGoogleMap({
    required String latitude,
    required String longitude,
    required PlaceModelTemp? places,
    required LatLng? selectedLocation,
    required PlaceModel? selectedPlace,
    required AsyncValue<List<LatLng>>? polylineAsync,
  }) {
    return GoogleMap(
      mapType: MapType.normal,
      onMapCreated: (GoogleMapController controller) async {
        mapController = controller;
        changeMapMode(mapController);
        // Move camera to bounds after the map is created
        _moveCameraToBounds(controller, latitude, longitude);
      },
      initialCameraPosition: CameraPosition(
        target: LatLng(double.parse(latitude), double.parse(longitude)),
        zoom: 14,
      ),
      markers: {
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: LatLng(double.parse(latitude), double.parse(longitude)),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'You are here'),
        ),
        if (selectedLocation != null)
          Marker(
            markerId: const MarkerId('destination'),
            position: selectedLocation,
            icon:
                BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
            infoWindow: const InfoWindow(title: ''),
          ),
        if (selectedLocation == null)
          ...places!.results!.map((result) {
            return Marker(
              markerId: MarkerId(result.placeId ?? ''),
              position: LatLng(
                result.geometry?.location?.lat ?? 0.0,
                result.geometry?.location?.lng ?? 0.0,
              ),
              onTap: () {
                showModalBottomSheet(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.r),
                      topRight: Radius.circular(30.r),
                    ),
                  ),
                  scrollControlDisabledMaxHeightRatio: 0.5,
                  context: context,
                  builder: (context) {
                    return PlaceDetailsWidget(
                      apiKey: ApiUrl.googleApiKey,
                      placeId: result.placeId ?? '',
                      placeTemp: selectedPlace,
                    );
                  },
                );
              },
              icon: icon!,
              infoWindow: InfoWindow(
                title: result.name ?? '',
              ),
            );
          }).toSet(),
      },
      polylines: polylineAsync != null
          ? polylineAsync.when(
              data: (polylinePoints) {
                return {
                  Polyline(
                    polylineId: const PolylineId("route"),
                    jointType: JointType.round,
                    points: polylinePoints,
                    color: AppColors.primaryColorTemp,
                    width: 5,
                  ),
                };
              },
              loading: () => {},
              error: (error, stack) {
                return {};
              },
            )
          : {},
    );
  }
}

Widget _buildPlaceList(List<PlaceModel> places, ref) {
  if (places.isNotEmpty) {
    final selectedPlace = ref.read(selectedPlaceProvider);

    if (selectedPlace == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(selectedPlaceProvider.notifier).state = places[0];
      });
    }
  }
  return SizedBox(
    height: 100,
    child: ListView.builder(
      shrinkWrap: true,
      itemCount: places.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return InteractiveMapCard(
          place: places[index],
        );
      },
    ),
  );
}


