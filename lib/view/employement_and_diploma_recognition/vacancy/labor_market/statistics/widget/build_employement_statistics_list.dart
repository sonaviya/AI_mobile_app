import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../component_library/lists/app_lists.dart';
import 'build_employment_statistic_grid_item.dart';

class BuildEmployementStatisticsList extends StatelessWidget {
  const BuildEmployementStatisticsList({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: ScreenUtil().setWidth(0.9),
        mainAxisSpacing: ScreenUtil().setHeight(12),
        crossAxisSpacing: ScreenUtil().setWidth(7),
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: AppLists.employmentStatisticList.length,
      itemBuilder: (BuildContext context, int index) {
        final item = AppLists.employmentStatisticList[index];
        return InkWell(
          onTap: () {},
          child: BuildEmploymentStatisticGridItem(
              title: item['title']!,
              imagePath: item['imagePath']!,
              description: item['description'],
              prices: item['prices'],
              imageBackground: item['imageBackground']),
        );
      },
    );
  }
}
