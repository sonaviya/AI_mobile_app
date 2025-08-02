import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/lists/app_lists.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'build_integration_resources_grid_item.dart';

class BuildIntegrationResources extends StatelessWidget {
  const BuildIntegrationResources({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: ScreenUtil().setWidth(1),
              mainAxisSpacing: ScreenUtil().setHeight(12),
              crossAxisSpacing: ScreenUtil().setWidth(7),
              mainAxisExtent: 200.sp,
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AppLists.integrationResourcesList.length,
            itemBuilder: (BuildContext context, int index) {
              final item = AppLists.integrationResourcesList[index];
              return InkWell(
                onTap: () {},
                child: BuildIntegrationResourcesGridItem(
                  title: item['title']!,
                  imagePath: item['imagePath']!,
                  description: item['description'],
                ),
              );
            },
          ),
          16.hb,
        ],
      ),
    );
  }
}
