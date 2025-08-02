import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/shimmer_effect.dart';
import '../../../api/api_url.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../providers/city_guide/interactive_map_of_quebec/place_detail_provider.dart';
import '../../../providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';
import '../views/points_of_service/widget/available_activity_place_detail_screen.dart';

final searchQueryProvider = StateProvider<String>((ref) => "");
final isLoadingProvider = StateProvider<bool>((ref) => false);

class BuildCityGuideSearchBar extends ConsumerStatefulWidget {
  const BuildCityGuideSearchBar({super.key});

  @override
  ConsumerState<BuildCityGuideSearchBar> createState() =>
      _BuildCityGuideSearchBarState();
}

class _BuildCityGuideSearchBarState
    extends ConsumerState<BuildCityGuideSearchBar> {
  TextEditingController _searchController = TextEditingController();

  Future<void> _moveToLocation(String placeId) async {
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
      final placeDetails =
          await fetchPlaceDetails(placeId, ApiUrl.googleApiKey);
      if (context.mounted) {
        Navigator.pop(context); // Close loading dialog

        if (placeDetails != null) {
          ref.watch(currentTraditionPageProvider.notifier).state = 0;
          Navigator.pushNamed(
            context,
            AvailableActivityPlaceDetailScreen.route,
            arguments: {
              "place": placeDetails,
              "place_icon": null,
              "place_type": "place",
            },
          );
        } else {
          Fluttertoast.showToast(msg: "No details found");
        }
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Close loading dialog
        Fluttertoast.showToast(msg: "Error fetching details");
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      ref.watch(searchQueryProvider.notifier).state = _searchController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final placePredictions = ref.watch(placePredictionsProvider);
    final searchController = ref.watch(searchInputProvider.notifier);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  searchController.state = value;
                  ref
                      .read(placePredictionsProvider.notifier)
                      .fetchPredictions(value);
                },
                decoration: InputDecoration(
                  hintText: "Search for services, places, or transport...",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r)),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(10.w),
                    child: Image.asset(
                      Images.searchIconImg,
                      height: 16.h,
                      width: 16.w,
                    ),
                  ),
                ),
              ),
            ),
            searchController.state.isNotEmpty
                ? IconButton(
                    icon: Icon(
                      Icons.clear,
                      size: 24.w,
                    ),
                    onPressed: () {
                       FocusScope.of(context).unfocus();
                       _searchController.clear();
                       ref.read(searchInputProvider.notifier).state = "";
                      ref.read(placePredictionsProvider.notifier).clearPredictions();
                    },
                  )
                : const SizedBox(),
          ],
        ),
        if (placePredictions.isLoading)
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: ShimmerEffect(
                child: Container(
              height: 10.h,
              decoration: BoxDecoration(
                  color: Colors.grey.shade500,
                  borderRadius: BorderRadius.circular(10.r)),
            )),
          ),
        if (placePredictions.hasError)
          Center(child: Text("Error: ${placePredictions.error}")),
        if (placePredictions.value?.isEmpty ?? true)
          const Center(child: Text(""))
        else
          Container(
            height: 200.h,
            margin: EdgeInsets.only(top: 5.w),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(10.r)),
            child: ListView.builder(
              itemCount: placePredictions.value!.length,
              itemBuilder: (context, index) {
                if (kDebugMode) {
                  print("placePredictions---$placePredictions");
                }
                return ListTile(
                  leading: const Icon(Icons.location_on),
                  title: Text(placePredictions.value![index]["description"]),
                  onTap: () {
                    _moveToLocation(placePredictions.value![index]["place_id"]);
                  },
                );
              },
            ),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

final googlePlacesProvider = Provider((ref) => GooglePlacesService());

class GooglePlacesService {
  final Dio _dio = Dio();
  final String apiKey = "AIzaSyBG_u4Esz5WxxwTRtJF47yxR2wOxuDATUo";

  Future<List<Map<String, dynamic>>> getPlacePredictions(
      String input, String location) async {
    if (input.isEmpty) return [];

    try {
      final response = await _dio.get(
        "https://maps.googleapis.com/maps/api/place/autocomplete/json",
        queryParameters: {
          "input": input,
          "key": apiKey,
          "location": location,
          "radius": "5000"
        },
      );

      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(response.data["predictions"]);
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}

final locationProvider = FutureProvider<LatLng>((ref) async {
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );
  return LatLng(position.latitude, position.longitude);
});
final searchInputProvider = StateProvider<String>((ref) => "");

final placePredictionsProvider = StateNotifierProvider<PlacePredictionsNotifier,
    AsyncValue<List<Map<String, dynamic>>>>(
  (ref) => PlacePredictionsNotifier(ref),
);

class PlacePredictionsNotifier
    extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  final Ref ref;
  Timer? _debounce;

  PlacePredictionsNotifier(this.ref) : super(const AsyncValue.data([]));

  Future<void> fetchPredictions(String input) async {
    if (input.length < 3) {
      state = const AsyncValue.data([]);
      return;
    }

    _debounce?.cancel(); // Cancel previous timer if exists
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      state = const AsyncValue.loading(); // Show loading indicator

      try {
        final location = await ref.read(locationProvider.future);
        final service = ref.read(googlePlacesProvider);

        final predictions = await service.getPlacePredictions(
            input, "${location.latitude},${location.longitude}");

        state = AsyncValue.data(predictions);
      } catch (e, stackTrace) {
        state = AsyncValue.error(e, stackTrace);
      }
    });
  }

  void clearPredictions() {
    _debounce?.cancel();
    state = const AsyncValue.data([]);
  }
}
