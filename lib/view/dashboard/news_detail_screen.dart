import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../component_library/colors/app_colors.dart';
import '../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class NewsDetailScreen extends StatefulWidget {
  const NewsDetailScreen({super.key});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.black,
              size: 14.w,
            ),
          ),
          title: CustomText(
            title: 'News',
            fontWeight: FontWeight.w700,
            textColor: AppColors.black,
            fontSize: 16.sp,
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  Images.news2Img,
                  height: 130.h,
                ),
              ),
              16.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    title: 'Monday, 10 May 2021',
                    fontWeight: FontWeight.w300,
                    textColor: AppColors.black,
                    fontSize: 12.sp,
                  ),
                  Image.asset(
                    Images.shareImg,
                    height: 24.h,
                    width: 24.w,
                  ),
                ],
              ),
              4.hb,
              CustomText(
                title:
                    'WHO classifies triple-mutant Covid variant from India as global health risk',
                fontWeight: FontWeight.w600,
                textColor: AppColors.black,
                fontSize: 14.sp,
              ),
              8.hb,
              CustomText(
                title: 'Berkeley Lovelace Jr.',
                fontWeight: FontWeight.w400,
                textColor: AppColors.black,
                fontSize: 12.sp,
              ),
              24.hb,
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  Images.news3Img,
                  height: 130.h,
                ),
              ),
              16.hb,
              CustomText(
                title:
                    r"The World Health Organization (WHO) has declared the triple-mutant Covid-19 variant, first identified in India, as a global health risk. The variant, officially known as B.1.617, has raised concerns worldwide due to its increased transmissibility and potential resistance to current vaccines.Experts emphasize the need for increased vigilance and global collaboration to mitigate the spread. “This variant demonstrates the unpredictable nature of the virus and the importance of ongoing research,” stated a WHO spokesperson.",
                fontWeight: FontWeight.w400,
                textColor: AppColors.black,
                fontSize: 12.sp,
              ),
            ],
          ),
        ));
  }
}
