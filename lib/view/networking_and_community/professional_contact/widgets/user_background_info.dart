import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class UserBackgroundInfo extends StatelessWidget {
  const UserBackgroundInfo({
    super.key,
    required List<String> services,
  }) : _services = services;

  final List<String> _services;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Summary",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          10.hb,
          Text(
            "Harvey Sapter is a business and commercial litigation lawyer based at Sapter & Associates in Montreal. With over 10 years of experience, he has successfully represented clients in corporate law, contract disputes, and conflict resolution.",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.6),
              fontSize: 12.sp,
            ),
          ),
          18.hb,
          Text(
            "Education",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          10.hb,
          Text(
            "•  LL.M. en Droit des Affaires - Université Laval, 2013",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.6),
              fontSize: 12.sp,
            ),
          ),
          10.hb,
          Text(
            "•  Barreau du Québec - Membre depuis 2014",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.6),
              fontSize: 12.sp,
            ),
          ),
          18.hb,
          Text(
            "Specialisation",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          10.hb,
          Text(
            "•  Business Law",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.6),
              fontSize: 12.sp,
            ),
          ),
          10.hb,
          Text(
            "•  Contract Law",
            style: TextStyle(
              color: AppColors.primaryColor.withOpacity(0.6),
              fontSize: 12.sp,
            ),
          ),
          18.hb,
          Text(
            "Services",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          10.hb,
          Wrap(
            runSpacing: 8.w,
            children: List.generate(
              _services.length,
              (index) {
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: Container(
                    padding: EdgeInsets.all(6.r),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      _services[index],
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
