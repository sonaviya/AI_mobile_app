import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class ToDoDialog extends StatelessWidget {
  const ToDoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 80.h),
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 45.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                  color: const Color(0xFF0D1F51),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        title: 'To do list',
                        fontWeight: FontWeight.w700,
                        textColor: AppColors.white,
                        fontSize: 12.sp,
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: CircleAvatar(
                          radius: 10.r,
                          backgroundColor: AppColors.white,
                          child: Icon(
                            Icons.close,
                            color: AppColors.primaryColorTemp,
                            size: 16.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Content Section
              Image.asset(
                Images.todoListImg,
                height: 212.h,
                fit: BoxFit.cover,
              ),
              12.hb,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      title: 'Open a new bank account',
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.primaryColorTemp,
                      fontSize: 20.sp,
                    ),
                    Image.asset(
                      Images.shareImg,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ],
                ),
              ),
              12.hb,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      title:
                          "Opening a bank account is an essential first step for managing your finances in Quebec. Here's how you can proceed:",
                      fontWeight: FontWeight.w700,
                      textColor: AppColors.primaryColorTemp,
                      fontSize: 12.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: CustomText(
                        title:
                            """1. Choose a Bank: Popular options include Desjardins, RBC, and BMO. Check newcomer offers like no fees or perks.
2. Bring Documents: Passport, proof of address, and possibly a Social Insurance Number (SIN).
3. Visit a Branch or Apply Online: Open a chequing account for daily needs, and set up online banking.
4. Request a Debit Card: Use it for purchases and ATM access.
""",
                        fontWeight: FontWeight.w400,
                        textColor: AppColors.primaryColorTemp,
                        fontSize: 12.sp,
                      ),
                    ),
                    Row(
                      children: [
                        CustomText(
                          title: "Tip:",
                          fontWeight: FontWeight.w700,
                          textColor: AppColors.primaryColorTemp,
                          fontSize: 12.sp,
                        ),
                        CustomText(
                          title: "Compare fees and services before choosing!",
                          fontWeight: FontWeight.w400,
                          textColor: AppColors.primaryColorTemp,
                          fontSize: 12.sp,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
