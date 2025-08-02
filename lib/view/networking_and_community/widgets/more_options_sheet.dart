import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/add_space_sheet.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/people_nearby_sheet.dart';

class MoreOptionsSheet extends StatelessWidget {
  const MoreOptionsSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.r),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          color: AppColors.white,
          width: double.infinity,
          height: 355.h,
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(100.r),
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 24.r,
                      width: 24.r,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primaryColor.withOpacity(0.2),
                        ),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Icon(
                        Icons.close,
                        color: const Color(0xFF717273),
                        size: 12.r,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    radius: 18.r,
                    child: Image.asset(
                      Images.goLivePng,
                      height: 16.r,
                      width: 16.r,
                    ),
                  ),
                  title: Text(
                    "Go Live",
                    style: TextStyle(
                      color: AppColors.primaryColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                ListTile(
                  onTap: () {
                    Navigator.pop(context);
                    showModalBottomSheet(
                      context: context,
                      scrollControlDisabledMaxHeightRatio: 0.9,
                      backgroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.r),
                          topRight: Radius.circular(16.r),
                        ),
                      ),
                      builder: (context) {
                        return const AddSpaceSheet();
                      },
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    radius: 18.r,
                    child: Image.asset(
                      Images.spacesPng,
                      height: 16.r,
                      width: 16.r,
                    ),
                  ),
                  title: Text(
                    "Spaces",
                    style: TextStyle(
                      color: AppColors.primaryColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    radius: 18.r,
                    child: Image.asset(
                      Images.photosWithoutCirclePng,
                      height: 16.r,
                      width: 16.r,
                    ),
                  ),
                  title: Text(
                    "Photos",
                    style: TextStyle(
                      color: AppColors.primaryColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    radius: 18.r,
                    child: Image.asset(
                      Images.postPng,
                      height: 16.r,
                      width: 16.r,
                    ),
                  ),
                  title: Text(
                    "Post",
                    style: TextStyle(
                      color: AppColors.primaryColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                ListTile(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      scrollControlDisabledMaxHeightRatio: 0.9,
                      backgroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.r),
                          topRight: Radius.circular(16.r),
                        ),
                      ),
                      builder: (context) {
                        return const PeopleNearbySheet();
                      },
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryColor,
                    radius: 18.r,
                    child: Image.asset(
                      Images.peopleNearbyPng,
                      height: 16.r,
                      width: 16.r,
                    ),
                  ),
                  title: Text(
                    "People nearby",
                    style: TextStyle(
                      color: AppColors.primaryColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
