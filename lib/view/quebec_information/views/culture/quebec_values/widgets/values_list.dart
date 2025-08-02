import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';
import '../../../../../../providers/quebec_information/culture/quebec_values_list_provider/quebec_values_list_provider.dart';

class ValuesTilesList extends ConsumerWidget {
  const ValuesTilesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final valuesList = ref.watch(quebecValuesListProvider);

    return Column(
      children: List.generate(
        valuesList.length,
        (index) {
          final item = valuesList[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: QuebecBasicTile(
              title: item.title,
              image: item.imagePath,
              description: item.description,
              hasDetailButton: false,
              imageSize: 50.r,
              descriptionFontSize: 12.sp,
              onTap: () {},
            ),
          );
        },
      ).animate().fadeIn().move(delay: 300.ms, duration: 600.ms),
    );
  }
}
