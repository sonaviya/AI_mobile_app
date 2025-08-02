import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class CustomExpanstionTile extends StatefulWidget {
  const CustomExpanstionTile({
    required this.description,
    required this.title,
    this.initiallyExpanded = false,
    super.key,
  });

  final String title;
  final String description;
  final bool initiallyExpanded;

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
          initiallyExpanded: widget.initiallyExpanded,
          tilePadding: EdgeInsets.symmetric(horizontal: 8.w),
          backgroundColor: AppColors.primaryColor,
          collapsedBackgroundColor: AppColors.primaryColor,
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          collapsedIconColor: AppColors.white,
          iconColor: AppColors.white,
          title: Text(
            widget.title,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.white,
              fontWeight: FontWeight.w700,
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
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: AppColors.primaryColor.withOpacity(0.1),
              ),
            ),
            child: Text(
              widget.description,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primaryColor.withOpacity(0.8),
                fontWeight: FontWeight.w300,
              ),
            ),
          )
      ],
    );
  }
}
