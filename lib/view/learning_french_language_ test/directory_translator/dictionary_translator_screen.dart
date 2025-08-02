import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/directory_translator/widgets/dictionary_translator_widget.dart';

import '../../../component_library/assets_names/images_names.dart';

class DictionaryTranslatorScreen extends ConsumerStatefulWidget {
  const DictionaryTranslatorScreen({super.key});

  static String route = "DictionaryTranslatorScreen";

  @override
  ConsumerState<DictionaryTranslatorScreen> createState() =>
      _DictionaryTranslatorScreenState();
}

class _DictionaryTranslatorScreenState
    extends ConsumerState<DictionaryTranslatorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  color: AppColors.white,
                  height: 60.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const BackButtonWidget(),
                      Expanded(
                          child: Center(
                        child: Text(
                          "Dictionary/Translator",
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color:
                                  AppColors.primaryColorTemp.withOpacity(0.80)),
                        ),
                      ))
                    ],
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                        child: _languageDropdown("French", Images.frenchImg),
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            scrollControlDisabledMaxHeightRatio: 0.9,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.r),
                                topRight: Radius.circular(16.r),
                              ),
                            ),
                            builder: (context) {
                              return const DictionaryTranslatorWidget();
                            },
                          );
                        }),
                    InkWell(
                      onTap: () {},
                      child: Image.asset(Images.translatorImg,
                          width: 30.w, height: 30.h),
                    ),
                    InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          scrollControlDisabledMaxHeightRatio: 0.9,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.r),
                              topRight: Radius.circular(16.r),
                            ),
                          ),
                          builder: (context) {
                            return const DictionaryTranslatorWidget();
                          },
                        );
                      },
                      child: _languageDropdown("English", Images.englishImg),
                    )
                  ],
                ),
                const SizedBox(height: 16),
                // Translation Cards
                Expanded(
                  child: ListView.builder(
                    itemCount: 2, // Number of translation entries
                    itemBuilder: (context, index) {
                      return _translationCard(
                        flag: index == 0 ? Images.frenchImg : Images.englishImg,
                        text: index == 0
                            ? "Bonjour, qu'est-ce qu'il se passe ?"
                            : "Hello, how are you today?",
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  Widget _languageDropdown(String language, String flag) {
    return Container(
      height: 36.h,
      padding: EdgeInsets.symmetric(horizontal: 11.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.black.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(flag, width: 24.w, height: 24.h),
              10.wb,
              Text(
                language,
                style: TextStyle(
                  color: AppColors.introTextColor.withOpacity(0.6),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          40.wb,
          Icon(Icons.keyboard_arrow_down_rounded, size: 14.w),
        ],
      ),
    );
  }

  Widget _translationCard({required String flag, required String text}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: AppColors.white,
        border: Border.all(color: AppColors.black.withOpacity(0.1)),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(flag, width: 24.w, height: 24.h),
            8.hb,
            Text(
              text,
              style: TextStyle(
                color: const Color(0xFF0D1F51),
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            8.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "120 words",
                  style: TextStyle(
                      fontWeight: FontWeight.w300,
                      color: AppColors.introTextColor.withOpacity(0.6),
                      fontSize: 12.sp),
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Image.asset(Images.volumeIconImg,
                          width: 24.w, height: 24.h),
                    ),
                    8.wb,
                    InkWell(
                      onTap: () {},
                      child: Image.asset(Images.copyIconImg,
                          width: 24.w, height: 24.h),
                    ),
                    8.wb,
                    InkWell(
                      onTap: () {},
                      child: Image.asset(Images.deleteIconImg,
                          width: 24.w, height: 24.h),
                    ),
                    8.wb,
                    InkWell(
                      onTap: () {},
                      child: Image.asset(Images.forwardIconImg,
                          width: 24.w, height: 24.h),
                    )
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
