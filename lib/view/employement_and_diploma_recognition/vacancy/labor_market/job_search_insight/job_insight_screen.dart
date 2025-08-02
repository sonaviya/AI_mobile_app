import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/api/api_url.dart';
import 'package:ir_mobile_app/api_model_classes/job_insight_model.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../api/api_services/job_services.dart';
import 'job_search _detail_screen.dart';

final jobSearchAdviceProvider =
    FutureProvider<List<JobInsightData>>((ref) async {
  final response = await JobServices.getJobSearchInsight();
  return response?.data ??
      []; // Assuming response.data is a List<JobAdviceModel>
});

class JobSearchInsightScreen extends ConsumerWidget {
  static const String route = 'JobSearchInsightScreen';

  const JobSearchInsightScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobSearchAdviceAsync = ref.watch(jobSearchAdviceProvider);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBarWithArrowIconNew(title: "Job Search Insight"),
            20.hb,
            Expanded(
              child: jobSearchAdviceAsync.when(
                data: (jobSearchAdviceList) {
                  if (jobSearchAdviceList.isEmpty) {
                    return const Center(
                        child: Text("No job insights available"));
                  }
                  return ListView.builder(
                    itemCount: jobSearchAdviceList.length,
                    itemBuilder: (context, index) {
                      final item = jobSearchAdviceList[index];
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => JobSearchDetailScreen(
                                    imagePath:
                                        "${ApiUrl.baseUrl}/${item.mediaUrl}",
                                    title: item.title!,
                                    detail: item.description!,
                                  )));
                        },
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 15.h),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(24.r),
                                  bottomRight: Radius.circular(24.r),
                                ),
                                child: CachedNetworkImage(
                                  imageUrl: Uri.encodeFull(
                                      "${ApiUrl.baseUrl}/${item.mediaUrl}" ??
                                          ''),
                                  fit: BoxFit.fill,
                                  height: 100.h,
                                  width: 100.w,
                                  progressIndicatorBuilder:
                                      (context, url, progress) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey.shade100,
                                      highlightColor: Colors.grey.shade300,
                                      child: Container(
                                        height: 100.h,
                                        width: 100.w,
                                        color: AppColors.darkGrey,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              12.wb,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title!,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textLightBlackColor,
                                      ),
                                      maxLines: 2,
                                    ),
                                    5.hb,
                                    Text(
                                      item.description!,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.jobNavTextColor,
                                      ),
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stackTrace) =>
                    const Center(child: Text("Error loading data")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
