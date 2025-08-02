import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/widget/build_on_demand_profession_list.dart';

import '../../../../../../component_library/colors/app_colors.dart';
import '../../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class BuildOnDemandProfession extends StatelessWidget {
  const BuildOnDemandProfession({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          16.hb,
          CustomText(
            title: "On Demand Profession",
            fontWeight: FontWeight.w600,
            textColor: AppColors.textLightBlackColor,
          ),
          const BuildOnDemandProfessionList(),
        ],
      ),
    );
  }
}
