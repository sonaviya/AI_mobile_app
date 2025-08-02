import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../component_library/assets_names/images_names.dart';
import '../employement_and_diploma_recognition/vacancy/widget/build_resume_upload_dialog.dart';

class EditProfileResumeScreen extends StatefulWidget {
  const EditProfileResumeScreen({super.key});

  @override
  State<EditProfileResumeScreen> createState() =>
      _EditProfileResumeScreenScreenState();
}

class _EditProfileResumeScreenScreenState
    extends State<EditProfileResumeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBarWithArrowIconNew(
                title: "Edit Profile",
                iconShow: true,
              ),
              24.hb,
              Text("Your Resume",
                  style: TextStyle(
                      color: const Color(0xFF8A8A8A),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400)),
              6.hb,
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    isScrollControlled: true,
                    builder: (context) {
                      return const BuildResumeUploadDialog();
                    },
                  );
                },
                child: Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF0F6),
                    borderRadius: BorderRadius.circular(12.0.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Rachel_Amanda_CV.pdf",
                            style: TextStyle(
                                color: const Color(0xFF000000),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400)),
                        Image.asset(
                          Images.uploadImg,
                          height: 20.h,
                          width: 20.w,
                        )
                      ],
                    ),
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
