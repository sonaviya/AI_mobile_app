import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/widgets/aspects_list.dart';

class ImportantLegalAspects extends StatelessWidget {
  const ImportantLegalAspects({super.key});
  static const route = 'ImportantLegalAspects';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            'Legal Aspect Guides',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textLightBlackColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        16.hb,
        const AspectsList(),
      ],
    );
  }
}
