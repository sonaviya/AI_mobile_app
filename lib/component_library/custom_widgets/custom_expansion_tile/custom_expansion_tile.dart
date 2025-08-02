import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../colors/app_colors.dart';
class CustomExpandableTile extends StatefulWidget {
  final String title;
  final List<String>? programs;
  final Color? expandedColor;
  final Color borderColor;
  final Color? collapsedColor;
  final Color? textColor;
  final Color? iconColor;
  final Widget customChild;
  final bool? addCustomChild;

  CustomExpandableTile({required this.title, this.programs,this.expandedColor,this.collapsedColor,this.customChild = const SizedBox(),this.addCustomChild = false,this.borderColor = Colors.transparent,this.textColor,this.iconColor});

  @override
  _CustomExpandableTileState createState() => _CustomExpandableTileState();
}

class _CustomExpandableTileState extends State<CustomExpandableTile> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with toggle icon
          InkWell(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                color: isExpanded
                    ? widget.expandedColor ??  AppColors.yellow.withOpacity(0.1)
                    : widget.collapsedColor ??  Colors.grey.shade100,
                border: Border.all(
                  color: isExpanded == true
                      ? Colors.transparent :widget.borderColor
                ),
              ),
              padding:  EdgeInsets.symmetric(
                vertical: 12.h,
                horizontal: 10.w,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                      color: widget.textColor ?? AppColors.textLightBlackColor ,
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_more: Icons.navigate_next_outlined,
                    color: widget.iconColor?? Colors.black,
                  ),
                ],
              ),
            ),
          ),
          // Expanded content
          if (isExpanded && widget.addCustomChild == false)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.textLightBlackColor1.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              padding:  EdgeInsets.all(8.w),
              margin:  EdgeInsets.only(top: 8.0.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.title} : ',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      color: AppColors.textLightBlackColor,
                    ),
                  ),
                  SizedBox(height: 8.sp),
                  for (int i = 0; i < widget.programs!.length ; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Text(
                        '${widget.programs?[i]}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          if(isExpanded && widget.addCustomChild == true ?? false)
            Visibility(
              visible: widget.addCustomChild ?? false,
                child: widget!.customChild)
        ],
      ),
    );
  }
}
