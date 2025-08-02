import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/widget/build_growing_item.dart';

import '../../../../../../providers/jobs/jobs_provider.dart';

class BuildOnDemandProfessionList extends ConsumerWidget {
  const BuildOnDemandProfessionList({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final inDemandProfessions = ref.watch(demandProfessionalsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // CustomTabBar(tabController: ,),
        SizedBox(
          height: 10.sp,
        ),
        SizedBox(
          height: 10.sp,
        ),
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: ScreenUtil().screenWidth < 600 ? 3 : 4,
            childAspectRatio: ScreenUtil().setWidth(0.72),
            mainAxisSpacing: ScreenUtil().setHeight(8.4),
            crossAxisSpacing: ScreenUtil().setWidth(7),
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: inDemandProfessions.length,
          itemBuilder: (BuildContext context, int index) {
            final item = inDemandProfessions[index];
            return InkWell(
              onTap: () {
                // Handle tap for item
              },
              child: BuildGrowingItem(
                title: item.title,
                imagePath: item.imagePath,
              ),
            );
          },
        ),
      ],
    );
  }
}
