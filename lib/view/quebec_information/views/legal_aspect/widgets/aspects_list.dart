import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/quebec_information/legal/important_legal_aspect_list_provider/important_legal_aspect_list_provider.dart';
import '../../../widgets/quebec_basic_tile.dart';

class AspectsList extends ConsumerWidget {
  const AspectsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final legalAspectsList = ref.watch(importantLegalAspectsListProvider);

    return legalAspectsList.when(
      data: (data) {
        // Check if the list is empty
        if (data.isEmpty) {
          return Center(
            child: Text(
              "No legal aspects available",
              style: TextStyle(fontSize: 16.sp),
            ),
          );
        }

        // Build the list
        return Column(
          children: List.generate(
            data.length,
            (index) {
              final item = data[index];
              return Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: QuebecBasicTile(
                  title: item.title ?? "Untitled",
                  image: item.imagePath ?? '',
                  imageSize: 80.h,
                  imageWidth: 80.r,
                  isNetworkImage: true,
                  description: item.description ?? "No description available",
                  onTap: () {
                    if (item.routePath != null) {
                      Navigator.pushNamed(context, item.routePath!);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("No route available for this item")),
                      );
                    }
                  },
                ),
              );
            },
          ).animate().fadeIn().move(delay: 300.ms, duration: 600.ms),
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
                Padding(
                  padding:  EdgeInsets.all(8.0.w),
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
                              borderRadius: BorderRadius.circular(10.r)
                          ),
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
      error: (error, stack) => Center(
        child: Text(
          "An error occurred: $error",
          style: TextStyle(fontSize: 16.sp, color: Colors.red),
        ),
      ),
    );
  }
}
