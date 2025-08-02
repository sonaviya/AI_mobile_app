import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class HealthOverviewTile extends StatefulWidget {
  const HealthOverviewTile({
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
  State<HealthOverviewTile> createState() => _HealthOverviewTileState();
}

class _HealthOverviewTileState extends State<HealthOverviewTile> {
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
          minTileHeight: 55.h,
          trailing: CircleAvatar(

            backgroundColor: AppColors.white.withOpacity(0.1),
            radius: 15.r,
            child: Icon(
              isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
              color: widget.titleTextColor ?? AppColors.white,
              size: 25.r,
            ),
          ),
          initiallyExpanded: widget.initiallyExpanded,
          tilePadding: EdgeInsets.symmetric(horizontal: 8.w),
          backgroundColor: widget.titleBgColor ?? AppColors.primaryColor,
          collapsedBackgroundColor:
          widget.titleBgColor ?? AppColors.primaryColor,
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
          ),
          collapsedIconColor: widget.titleTextColor ?? AppColors.white,

          iconColor: widget.titleTextColor ?? AppColors.white,
          title: Padding(
            padding:  EdgeInsets.all(8.r),
            child: Text(
              widget.title,
              style: TextStyle(
                fontSize: 14.sp,
                color: widget.titleTextColor ?? AppColors.white,
                fontWeight: FontWeight.w600,
              ),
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
                  color: AppColors.backGroundFadedColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: widget.child ??
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
              )
      ],
    );
  }
}
