import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../providers/jobs/jobs_provider.dart';
import 'build_growing_item.dart';

class BuildGrowingSectorList extends ConsumerWidget {
  const BuildGrowingSectorList({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final growingSectorList = ref.watch(growingSectorsProvider);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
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
            itemCount: growingSectorList.length,
            itemBuilder: (BuildContext context, int index) {
              final item = growingSectorList[index];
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
      ),
    );
  }

}
