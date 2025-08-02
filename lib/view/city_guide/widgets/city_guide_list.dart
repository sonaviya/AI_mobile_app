import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/city_guide/views/interactive_map/interactive_map_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/local_services_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/points_of_service_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/transportation_options/transportation_options_view.dart';

class CityGuideList extends ConsumerStatefulWidget {
  const CityGuideList({super.key});

  @override
  ConsumerState<CityGuideList> createState() => _CityGuideListState();
}

class _CityGuideListState extends ConsumerState<CityGuideList> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildCityGuideCard(
              image: Images.localServiceImg,
              title: 'Local Services',
              onTap: () {
                Navigator.pushNamed(context, QuebecLocalServicesView.route);
              },
            ),
            buildCityGuideCard(
              image: Images.pointOfInterestImg,
              title: 'Point of Interest',
              onTap: () {
                Navigator.pushNamed(context, QuebecPointsOfInterestView.route);
              },
            ),
            buildCityGuideCard(
              image: Images.transportationImg,
              title: 'Transportations',
              onTap: () {
                Navigator.pushNamed(context, TransportationOptionsView.route);
              },
            ),
          ],
        ),
        20.hb,
        Container(
          height: 240.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            image: DecorationImage(
              image: AssetImage(Images.guideMapImg),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: InkWell(
                    onTap: () async {
                      // await _fetchCurrentCity(); // Wait for location before navigation
                      if (currentLat.isNotEmpty && currentLng.isNotEmpty) {
                        if (context.mounted) {
                          Navigator.pushNamed(
                            context,
                            InteractiveMapView.route,
                            arguments: {
                              'city': currentCityName,
                              'latitude': currentLat,
                              'longitude': currentLng,
                            },
                          );
                        }
                      } else {
                        Fluttertoast.showToast(
                            msg: "Unable to get location. Try again.");
                      }
                    },
                    child: Image.asset(
                      Images.exploreQuebecMapImg,
                      height: 60.h,
                    ),
                  ),
                ),
              16.hb,
            ],
          ),
        ),
      ],
    );
  }

  buildCityGuideCard(
      {required String image,
      required String title,
      required GestureTapCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 70.h,
        child: Column(
          children: [
            Image.asset(
              image,
              height: 28.h,
              width: 28.w,
            ),
            15.hb,
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF5F6368),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
