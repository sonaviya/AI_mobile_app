import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';

import '../colors/app_colors.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({
    this.onTap,
    super.key,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40.r),
      onTap: () {
        if (onTap != null) {
          onTap!();
          return;
        }
        Navigator.pop(context);
      },
      child: Image.asset(
        Images.back,
        height: 24.h,
        width: 24.w,
      ),
    );
  }
}

class BackArrowWidget extends StatelessWidget {
  const BackArrowWidget({
    this.onTap,
    super.key,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40.r),
      onTap: () {
        if (onTap != null) {
          onTap!();
          return;
        }
        Navigator.pop(context);
      },
      child: Image.asset(
        Images.backIconImg,
        height: 18.h,
        width: 18.w,
      ),
    );
  }
}
class ForwardButtonWidget extends StatelessWidget {
  const ForwardButtonWidget({
    this.onTap,
    super.key,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40.r),
      onTap: () {
        if (onTap != null) {
          onTap!();
          return;
        }
        Navigator.pop(context);
      },
      child: Image.asset(
        Images.forward,
        height: 24.h,
        width: 24.w,
      ),
    );
  }
}