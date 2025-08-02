import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../providers/jobs/job_vacancy_resume_upload_provider.dart';
import 'build_upload_pdf_box.dart';

class BuildResumeUploadDialog extends StatelessWidget {
  const BuildResumeUploadDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState1) => Padding(
        padding: EdgeInsets.all(24.0.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  "For best results, upload your resumes!",
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color:
                      AppColors.introTextColor),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 30.h,
                    width: 30.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: AssetImage(
                              Images.cross,
                            ),
                            fit: BoxFit.contain)),
                  ),
                )
              ],
            ),
            15.hb,
            Consumer(
              builder: (context, ref, child) {
                final pdfState =
                ref.watch(pdfProvider);
                return Column(
                  children: [
                    BuildUploadPdfBox(
                      title: "Resume",
                      description:
                      "upload your Resume",
                      uploadPdf: () => ref
                          .read(pdfProvider.notifier)
                          .pickAndUploadPdf(),
                    ),
                    15.hb,
                    if (pdfState.selectedPdf != null)
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors
                              .backGroundWhite,
                          borderRadius:
                          BorderRadius.circular(
                              12.r),
                        ),
                        width: double.infinity,
                        height: 50.h,
                        child: Padding(
                          padding:
                          EdgeInsets.symmetric(
                              horizontal: 15.w),
                          child: Row(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .center,
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              Text(
                                pdfState
                                    .selectedPdf!.path
                                    .split('/')
                                    .last,
                                style: TextStyle(
                                  color: AppColors
                                      .primaryColorTemp,
                                  fontSize: 14.sp,
                                  fontWeight:
                                  FontWeight.w500,
                                ),
                              ),
                              InkWell(
                                onTap: () => ref
                                    .read(pdfProvider
                                    .notifier)
                                    .removePdf(),
                                child: Image.asset(
                                  Images.delate,
                                  height: 30.h,
                                  width: 30.w,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final pdfState =
                ref.watch(pdfProvider);
                return Column(
                  children: [
                    BuildUploadPdfBox(
                      title: "Motivation Letter",
                      description:
                      "upload your Motivation Letter",
                      uploadPdf: () => ref
                          .read(pdfProvider.notifier)
                          .pickAndUploadPdfMotivational(),
                    ),
                    15.hb,
                    if (pdfState
                        .pdfSizeInMBMotivational !=
                        null)
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors
                              .backGroundWhite,
                          borderRadius:
                          BorderRadius.circular(
                              12.r),
                        ),
                        width: double.infinity,
                        height: 50.h,
                        child: Padding(
                          padding:
                          EdgeInsets.symmetric(
                              horizontal: 15.w),
                          child: Row(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .center,
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              Text(
                                pdfState
                                    .selectedPdfMotivational!
                                    .path
                                    .split('/')
                                    .last,
                                style: TextStyle(
                                  color: AppColors
                                      .primaryColorTemp,
                                  fontSize: 14.sp,
                                  fontWeight:
                                  FontWeight.w500,
                                ),
                              ),
                              InkWell(
                                onTap: () => ref
                                    .read(pdfProvider
                                    .notifier)
                                    .removePdf(),
                                child: Image.asset(
                                  Images.delate,
                                  height: 30.h,
                                  width: 30.w,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            150.hb,
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                AppColors.primaryColor,
                minimumSize:
                Size(double.infinity, 50.h),
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(100.r),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Save",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
