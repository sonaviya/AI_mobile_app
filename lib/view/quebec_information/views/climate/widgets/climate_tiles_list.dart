import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/climate_details_view.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../api/api_services/quebec_information/quebec_information_services.dart';
import '../../../../../providers/quebec_information/climate/quebec_climate_list_provider/quebec_climate_list_provider.dart'; // Assuming ClimateModel is imported correctly

class ClimateTilesList extends ConsumerWidget {
  const ClimateTilesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final climateListAsyncValue = ref.watch(quebecClimateListProvider);

    return climateListAsyncValue.when(
      data: (climateData) {
        // If no data, show a message
        if (climateData == null || climateData.data!.isEmpty) {
          return Center(
            child: Text(
              'No climate data available.',
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textLightBlackColor.withOpacity(0.7),
              ),
            ),
          );
        }

        return Column(
          children: List.generate(
            climateData.data!.length,
            (index) {
              final item = climateData.data![index];
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        ' ${item.title} ',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    QuebecBasicTile(
                      title: ' ${item.title} ',
                      image: item.imagePath!,
                      imageSize: 80.r,
                      imageWidth: 80.r,
                      isNetworkImage: true,
                      description: item.description!,
                      onTap: () async {
                        // Show a loading indicator while API calls are being made
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return const Center(
                                child: CircularProgressIndicator());
                          },
                        );
                        // Fetch the data from APIs
                        final seasonalData =
                            await QuebecInformationServices.getSeasonalData(
                                item.id!);
                        final packingData =
                            await QuebecInformationServices.getPackingListData(
                                item.id!);
                        final recommendedActivitiesData =
                            await QuebecInformationServices
                                .getRecommendedActivities(item.id!);
                        if (context.mounted) {
                          Navigator.pop(context);
                          Navigator.pushNamed(
                            context,
                            ClimateDetailsView.route,
                            arguments: {
                              'climate': item,
                              'seasonal_data': seasonalData ?? seasonalData,
                              'packing_data': packingData,
                              'recommended_activitiesData':
                                  recommendedActivitiesData,
                            },
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
      loading: () => Shimmer.fromColors(
        baseColor: Colors.grey.shade100,
        highlightColor: Colors.grey.shade300,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: 10,
          itemBuilder: (context, index) {
            return Column(
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 8.h),
                  height: 15.h,
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey,
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0.w),
                  child: Row(
                    children: [
                      Container(
                        height: 90.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.darkGrey,
                        ),
                        width: 90.h,
                      ),
                      10.wb,
                      Expanded(
                        child: Container(
                          height: 90.h,
                          decoration: BoxDecoration(
                              color: AppColors.darkGrey,
                              borderRadius: BorderRadius.circular(10.r)),
                          width: double.infinity,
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
      error: (error, stackTrace) => Center(
        child: Text(
          'Failed to load climate data.',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}
