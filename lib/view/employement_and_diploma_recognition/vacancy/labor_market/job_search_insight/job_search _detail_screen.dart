import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/assets_names/images_names.dart';


class JobSearchDetailScreen extends StatelessWidget {
  static const String route = "JobSearchDetailScreen";
  final String? imagePath;
  final String? detail;
  final String? title;

  const JobSearchDetailScreen({super.key, this.imagePath, this.detail,this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child:
          ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.r),
              bottomRight: Radius.circular(24.r),
            ),
            child: CachedNetworkImage(
              imageUrl: Uri.encodeFull(
                  imagePath ?? ""),
              fit: BoxFit.fill,
              height: 360.h,
                width: MediaQuery.of(context).size.width,
              progressIndicatorBuilder:
                  (context, url, progress) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey.shade100,
                  highlightColor: Colors.grey.shade300,
                  child: Container(
                    height: 360.h,
                    width: double.infinity,
                    color: AppColors.darkGrey,
                  ),
                );
              },
            ),
          )),
          Positioned(
            top: 50.h,
            left: 20.w,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset(
                Images.arrow_left,
                height: 40.sp,
                width: 40.sp,
              ),
            ),
          ),

          // Bookmark & Share Icons
          Positioned(
            top: 50,
            right: 20,
            child: Row(
              children: [
                Image.asset(
                  Images.save,
                  height: 40.sp,
                  width: 40.sp,
                ),
                8.wb,
                Image.asset(
                  Images.share,
                  height: 40.sp,
                  width: 40.sp,
                ),
              ],
            ),
          ),

          // White Content Container
          Positioned(
            top: 200.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                       title ??"",
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.introTextColor),
                      ),
                      10.hb,
                      Text(
                        detail ??"",
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.introTextColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
