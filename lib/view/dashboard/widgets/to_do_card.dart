import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/tag_widget.dart';

class ToDoCard extends StatelessWidget {
  const ToDoCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 342.w,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          color: AppColors.primaryColorTemp.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        height: 150.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            image: DecorationImage(
                image: AssetImage(Images.todoListImg), fit: BoxFit.fill)),
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: EdgeInsets.only(bottom: 12.h, left: 12.w),
          child: CustomText(
            title: 'Open a bank\n account',
            fontWeight: FontWeight.w900,
            textColor: AppColors.black,
            fontSize: 16.sp,
          ),
        ),
      ),
    );
  }
}
