import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../api/api_url.dart';
import '../../../../../api_model_classes/local_service_place_model.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../component_library/custom_widgets/shimmer_effect.dart';
import '../../../../../providers/city_guide/interactive_map_of_quebec/place_detail_provider.dart';
import '../../../../../providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';
import '../../points_of_service/widget/available_activity_place_detail_screen.dart';

class LocalServicePlaceList extends ConsumerWidget {
  final LocalServicePlaceModel placeModel;
  final String selectedService;

  const LocalServicePlaceList(
      {super.key, required this.placeModel, required this.selectedService});

  String extractLocation(String compoundCode) {
    List<String> parts = compoundCode.split(" ");
    parts.removeAt(0);
    String location = parts.join(" ");

    return location.replaceAll(", Canada", "").trim();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      shrinkWrap: true,
      // controller: scrollController,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: placeModel.results!.length,
      itemBuilder: (context, index) {
        final place = placeModel.results![index];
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
                  ref.watch(currentTraditionPageProvider.notifier).state = 0;
                  Navigator.pushNamed(
                    context,
                    AvailableActivityPlaceDetailScreen.route,
                    arguments: {
                      "place": placeDetails,
                      "place_icon": null,
                      "place_type": selectedService,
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
                                '${ApiUrl.googleMapImageUrl}${place.photos!.first.photoReference!}&key=${ApiUrl.googleApiKey}',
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
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                      place.openingHours != null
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
                                  place.openingHours!.openNow!
                                      ? "Open"
                                      : "Close",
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
                      place.plusCode != null
                          ? Row(
                              children: [
                                Image.asset(
                                  Images.liveLocationCircleIcon,
                                  height: 28.h,
                                  width: 28.w,
                                ),
                                8.wb,
                                Text(
                                  place.plusCode != null
                                      ? extractLocation(
                                          place.plusCode!.compoundCode!)
                                      : "",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF0265CB),
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox(),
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
      },
    );
  }
}
