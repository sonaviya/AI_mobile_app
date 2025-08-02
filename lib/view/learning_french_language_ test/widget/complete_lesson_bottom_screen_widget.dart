import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void CompleteLessonBottomScreenWidget(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Allow full height control
    backgroundColor: Colors.transparent, // Transparent background
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// **Close Button (Top Right)**
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close, size: 28.w, color: Colors.black),
                ),
              ),

              /// **Success Icon**
              SizedBox(height: 10.h),
              CircleAvatar(
                radius: 40.r,
                backgroundColor: Colors.grey[200],
                child: Icon(Icons.star, size: 40.w, color: Colors.amber),
              ),

              /// **Title**
              SizedBox(height: 10.h),
              Text(
                "Good job",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              /// **Pronunciation Box**
              SizedBox(height: 16.h),
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    Icon(Icons.volume_up, size: 20.w),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bonjour",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Hello! / Good Day!",
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// **Description Text**
              SizedBox(height: 16.h),
              Text(
                'We slightly pronounce the “r” at the end of “bonjour” (hello).',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.sp, color: Colors.black),
              ),

              /// **Continue Button**
              SizedBox(height: 20.h),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF001E75),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 50.w),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "Continue",
                  style: TextStyle(fontSize: 16.sp, color: Colors.white),
                ),
              ),

              SizedBox(height: 10.h),
              Container(
                height: 5.h,
                width: 50.w,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
