import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/widget/build_growing_sector_list.dart';

import '../../../../../../component_library/colors/app_colors.dart';
import '../../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class BuildGrowingSector extends StatelessWidget {
  const BuildGrowingSector({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        16.hb,
        CustomText(
          title: "Growing Sector",
          fontWeight: FontWeight.w600,
          textColor: AppColors.textLightBlackColor,
        ),
        const BuildGrowingSectorList(),
      ],
    );
  }
}
