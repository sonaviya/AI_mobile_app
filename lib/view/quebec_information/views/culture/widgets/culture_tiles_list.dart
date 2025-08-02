import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';

import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/quebec_information/culture/quebec_culture_list_provider/quebec_culture_list_provider.dart';

class CultureTilesList extends ConsumerWidget {
  const CultureTilesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cultureList = ref.watch(quebecCultureListProvider);

    return Container(
      color: AppColors.white,
      child: Column(
        children: List.generate(
          cultureList.length,
          (index) {
            final item = cultureList[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: QuebecBasicTile(
                title: item.title,
                image: item.imagePath,
                description: item.description,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    item.routePath!,
                  );
                },
              ),
            );
          },
        )/*.animate().fadeIn().move(delay: 300.ms, duration: 600.ms),*/
      ),
    );
  }
}
