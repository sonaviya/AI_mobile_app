import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class CustomExpanstionTile extends StatefulWidget {
  const CustomExpanstionTile({
    required this.description,
    required this.title,
    this.initiallyExpanded = false,
    this.titleBgColor,
    this.titleTextColor,
    this.child,
    this.customChild,
    super.key,
  });

  final String title;
  final String description;
  final bool initiallyExpanded;
  final Color? titleBgColor;
  final Color? titleTextColor;
  final Widget? child;
  final Widget? customChild;

  @override
  State<CustomExpanstionTile> createState() => _CustomExpanstionTileState();
}

class _CustomExpanstionTileState extends State<CustomExpanstionTile> {
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpansionTile(
          minTileHeight: 33.h,
          initiallyExpanded: widget.initiallyExpanded,
          tilePadding: EdgeInsets.symmetric(horizontal: 8.w),
          backgroundColor: widget.titleBgColor ?? AppColors.primaryColor,
          collapsedBackgroundColor:
              widget.titleBgColor ?? AppColors.primaryColor,
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          collapsedIconColor: widget.titleTextColor ?? AppColors.white,
          iconColor: widget.titleTextColor ?? AppColors.white,
          title: Text(
            widget.title,
            style: TextStyle(
              fontSize: 12.sp,
              color: widget.titleTextColor ?? AppColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          onExpansionChanged: (value) {
            setState(() {
              isExpanded = value;
            });
          },
        ),
        if (isExpanded) 12.hb,
        if (isExpanded)
          widget.customChild ??
              Container(
                padding: EdgeInsets.all(8.r),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: AppColors.black.withOpacity(0.1),
                  ),
                ),
                child: widget.child ??
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primaryColorTemp,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
              )
      ],
    );
  }
}
