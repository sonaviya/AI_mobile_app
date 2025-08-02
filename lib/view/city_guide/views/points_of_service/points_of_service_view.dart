import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:ir_mobile_app/providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/available_activity_place_detail_screen.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/build_point_of_service_cities.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/build_point_of_service_find_activities_search.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/build_point_of_service_header.dart';
import '../../../../api/api_url.dart';
import '../../../../component_library/custom_widgets/shimmer_effect.dart';
import '../../../../providers/city_guide/interactive_map_of_quebec/place_detail_provider.dart';
import '../../../../providers/city_guide/point_of_interest/point_of_interest_provider.dart';


class QuebecPointsOfInterestView extends ConsumerStatefulWidget {
  const QuebecPointsOfInterestView({super.key});

  static String route = "QuebecPointsOfInterestView";

  @override
  QuebecPointsOfInterestViewState createState() =>
      QuebecPointsOfInterestViewState();
}

class QuebecPointsOfInterestViewState
    extends ConsumerState<QuebecPointsOfInterestView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;
  int selectedIndex = 0;
  List categoriesList = [
    "Things To Do",
    "Nearby",
    "Museum",
    "Kids attractions",
    "Religious Sites",
    "Landmark",
  ];
  final List<String> adImages = [
    Images.localProductImg,
    Images.localProductImg,
    Images.localProductImg,
    Images.localProductImg,
    Images.localProductImg,
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        setState(() {
          _currentPage = (_currentPage + 1) % adImages.length;
          _pageController.animateToPage(
            _currentPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  String extractLocation(String compoundCode) {
    List<String> parts = compoundCode.split(" ");
    parts.removeAt(0);
    String location = parts.join(" ");

    return location.replaceAll(", Canada", "").trim();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectAvailableActivityCity);
    final selectCategory = ref.watch(selectedCategoryProvider);
    final selectedIndex = ref.watch(selectedCategoryIndexProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.hb,
            const BuildPointOfServiceHeader(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      8.hb,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: 20.h,
                            width: 20.h,
                          ),
                          BuildPointOfServiceCities(
                              isActivitiesEvents: false,
                              isActivitiesDashboard: false,
                            isStatistics: false,
                            isTrending: false,
                            isSchool: false,
                              selectedCity: selectedCity ?? 'Select city'),
                          SizedBox(
                            height: 20.h,
                            width: 20.h,
                          )
                        ],
                      ),
                      if (selectedCity != null && selectedCity.isNotEmpty) ...[
                        8.hb,
                        const BuildPointOfServiceFindActivitiesSearch(),
                        8.hb,
                        Text(
                          'Categories',
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.black,
                          ),
                        ),
                        20.hb,
                        SizedBox(
                          height: 38.h,
                          child: ListView.builder(
                            itemCount: categoriesList.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              bool isSelected = selectedIndex == index;
                              return InkWell(
                                onTap: () {
                                  ref
                                      .watch(selectedCategoryProvider.notifier)
                                      .state = categoriesList[index];
                                  ref
                                      .read(selectedCategoryIndexProvider
                                      .notifier)
                                      .state = index;
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 2.w),
                                  height: 38.h,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF001E75)
                                        : const Color(0xFF0265CB)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(10.w),
                                      child: Text(
                                        categoriesList[index],
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: isSelected
                                              ? AppColors.white
                                              : AppColors.primaryColorTemp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        20.hb,
                        Container(
                            height: 160.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Stack(children: [
                              PageView.builder(
                                controller: _pageController,
                                itemCount: adImages.length,
                                onPageChanged: (index) {
                                  setState(() {
                                    _currentPage = index;
                                  });
                                },
                                itemBuilder: (context, index) {
                                  return _buildAdCard(index);
                                },
                              ),
                              _buildPageIndicator(),
                            ])),
                        20.hb,
                        Consumer(builder: (context, ref, child) {
                          final placesAsyncValue = ref
                              .watch(availableActivitiesProvider(selectedCity));
                          return placesAsyncValue.when(
                              data: (placeModel)
                          {
                            if (placeModel == null ||
                                placeModel.results!.isEmpty) {
                              return _buildNoPlaceFound(
                                  selectCategory: selectCategory,
                                  selectedCity: selectedCity);
                            }
                            return selectedIndex == -1
                                ? Container()
                                :
                            // All Available Activities Section
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${placeModel.results!
                                          .length} Available Activities Found',
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors
                                            .textLightBlackColor,
                                      ),
                                    ),
                                  ],
                                ),
                                20.hb,
                                // Places List (Wrap with Expanded)
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics:
                                  const NeverScrollableScrollPhysics(),
                                  itemCount: placeModel.results!.length,
                                  // Replace with actual places count
                                  itemBuilder: (context, index) {
                                    final place =
                                    placeModel.results![index];
                                    return _buildPlaceCard(
                                        place: place,
                                        selectCategory: selectCategory);
                                  },
                                ),
                              ],
                            );
                          },
                          loading: () => const Center(
                          child: CircularProgressIndicator(),
                          ),
                          error: (err, stack) => _buildErrorWidget(
                          err: err.toString(), stack: stack.toString()));

                        }),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdCard(index) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(adImages[index]),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 35.h,
              width: 155.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.r),
                color: Colors.white.withOpacity(0.7),
              ),
              child: Center(
                child: Text(
                  "Fière partenaire",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Positioned(
      bottom: 10.h,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          adImages.length,
              (index) =>
              Container(
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: _currentPage == index ? 10.w : 6.w,
                height: _currentPage == index ? 10.w : 6.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? const Color(0xFF0265CB)
                      : Colors.white,
                ),
              ),
        ),
      ),
    );
  }

  Widget _buildNoPlaceFound({selectCategory, selectedCity}) {
    return Center(
      child: Text("No places found for $selectCategory in $selectedCity."),
    );
  }

  Widget _buildPlaceCard({place, selectCategory}) {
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
          final placeDetails =
          await fetchPlaceDetails(place.placeId!, ApiUrl.googleApiKey);
          if (context.mounted) {
            Navigator.pop(context); // Close loading dialog

            if (placeDetails != null) {
              ref
                  .watch(currentTraditionPageProvider.notifier)
                  .state = 0;
              Navigator.pushNamed(
                context,
                AvailableActivityPlaceDetailScreen.route,
                arguments: {
                  "place": placeDetails,
                  "place_icon": null,
                  "place_type": selectCategory,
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
      },
      child: Container(
        height: 120.h,
        margin: EdgeInsets.only(bottom: 12.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(21.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(21.r),
              ),
              width: 120.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: place.photos != null && place.photos!.isNotEmpty
                    ? CachedNetworkImage(
                  imageUrl:
                  'https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photoreference=${place
                      .photos!.first.photoReference!}&key=${ApiUrl
                      .googleApiKey}',
                  fit: BoxFit.cover,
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
                    : Container(
                    height: 180.h,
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
                    )),
              ),
            ),
            10.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment:
                //     MainAxisAlignment
                //         .spaceAround,
                children: [
                  Text(
                    place.name ?? "",
                    style: TextStyle(
                      fontSize: 16.sp,
                      overflow: TextOverflow.ellipsis,
                      color: AppColors.primaryColorTemp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  8.hb,
                  place.openingHours != null && place.openingHours!.openNow != null
                      ? Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: place.openingHours!.openNow!
                            ? AppColors.green
                            : AppColors.red),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 8.w, vertical: 2.h),
                      child: Text(
                        place.openingHours!.openNow! ? "Open" : "Close",
                        style: TextStyle(
                          fontSize: 14.sp,
                          overflow: TextOverflow.ellipsis,
                          color: AppColors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  )
                      : const SizedBox(),
                  8.hb,
                  place.plusCode != null
                      ? Row(
                    children: [
                      Image.asset(
                        Images.liveLocationCircleIcon,
                        height: 28.h,
                        width: 28.w,
                      ),
                      8.wb,
                      Expanded(
                        child: Text(
                          extractLocation(place.plusCode!.compoundCode!),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF0265CB),
                          ),
                        ),
                      )
                    ],
                  )
                      : const SizedBox(),
                  8.hb,
                  Row(
                    children: [
                      Text(
                        place.rating.toString(),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textLightBlackColor,
                        ),
                      ),
                      4.wb,
                      Icon(Icons.star, color: AppColors.yellow, size: 16.r),
                      4.wb,
                      Text(
                        '(${place.userRatingsTotal!} reviews)',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF5F6368),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildErrorWidget({err, stack}) {
    return Center(
        child: Column(
          children: [
            30.hb,
            Text(
              err.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textLightBlackColor,
              ),
            ),
          ],
        ));
  }
}
