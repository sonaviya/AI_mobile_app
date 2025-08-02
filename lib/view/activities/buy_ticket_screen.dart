import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../component_library/assets_names/images_names.dart';
import '../../component_library/custom_widgets/app_filled_button.dart';

class BuyTicketScreen extends StatefulWidget {
  static String route = "BuyTicketScreen";
  const BuyTicketScreen({super.key});

  @override
  State<BuyTicketScreen> createState() => _BuyTicketScreenState();
}

class _BuyTicketScreenState extends State<BuyTicketScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 40.h,
                child: const Row(
                  children: [BackButtonWidget()],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      10.hb,
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.r),
                        child: Image.asset(
                          Images.news2Img,
                          height: 128.h,
                          width: double.infinity,
                          fit: BoxFit.fill,
                        ),
                      ),
                      20.hb,
                      CustomText(
                        title: "Monday, 10 May 2021",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        textColor: Colors.black,
                      ),
                      16.hb,
                      CustomText(
                        title: "Workshop on preparing a CV",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        textColor: Colors.black,
                      ),
                      10.hb,
                      Container(
                        height: 85.h,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        alignment: Alignment.center,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6.w, vertical: 12.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    title: "Hirondelle",
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    textColor: Colors.black,
                                  ),
                                  8.hb,
                                  CustomText(
                                    title: "3145 Followers",
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w300,
                                    textColor: Colors.black,
                                  ),
                                ],
                              ),
                              AppFilledButton(
                                title: "Follow",
                                onTap: () {},
                                color: const Color(0xFF0D1F51),
                                textColor: Colors.white,
                                height: 40.h,
                                width: 100.w,
                                radius: 10.r,
                              ),
                            ],
                          ),
                        ),
                      ),
                      18.hb,
                      Image.asset(Images.checkMarkCircle,
                          height: 24.h, width: 24.w),
                      12.hb,
                      Row(
                        children: [
                          Image.asset(Images.usDollarCircle,
                              height: 24.h, width: 24.w),
                          5.wb,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                title: "Refund policy",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                textColor: Colors.black,
                              ),
                              CustomText(
                                title: "Refinds up to 7 days before event",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w300,
                                textColor: Colors.black,
                              ),
                            ],
                          )
                        ],
                      ),
                      14.hb,
                      Container(
                        height: 85.h,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6.w, vertical: 6.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                title: "About this event",
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                textColor: Colors.black,
                              ),
                              8.hb,
                              CustomText(
                                title:
                                    "This event will allow you to improve your CV.",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w300,
                                textColor: Colors.black,
                              ),
                              8.hb,
                              CustomText(
                                title: "Read more",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                textColor: Color(0xFF0D1F51),
                              ),
                            ],
                          ),
                        ),
                      ),
                      30.hb,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            title: "Location",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            textColor: Colors.black,
                          ),
                          CustomText(
                            title: "Show map",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            textColor: Color(0xFF0D1F51),
                          ),
                        ],
                      ),
                      15.hb,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(Icons.location_on,
                              color: const Color(0xFF0D1F51), size: 24.w),
                          8.wb,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  title: "L’Hirondelle",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  textColor: Color(0xFF0D1F51),
                                ),
                                CustomText(
                                  title:
                                      "L’Hirondelle, 4652 Rue Jeanne-Manse, Montreal, QC H2V 4J4",
                                  // overflow: TextOverflow.ellipsis,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w300,
                                  textColor: const Color(0xFF0D1F51),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      30.hb,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            title: "Free",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w300,
                            textColor: Colors.black,
                          ),
                          AppFilledButton(
                            title: "Get tickets",
                            onTap: () {},
                            color: const Color(0xFF0D1F51),
                            textColor: Colors.white,
                            height: 40.h,
                            width: 100.w,
                            radius: 10.r,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
