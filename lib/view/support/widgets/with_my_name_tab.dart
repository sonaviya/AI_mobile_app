import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/support/widgets/custom_text_field_with_label.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../component_library/custom_widgets/image_components/image_display_widget.dart';
import '../../../component_library/utils/constants/constants.dart';

class WithMyNameTab extends StatelessWidget {
  WithMyNameTab({super.key});

  final TextEditingController phoneController = TextEditingController();
  String initialCountry = 'CA'; // Default to Canada
  PhoneNumber number = PhoneNumber(isoCode: 'CA');

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(pageSidePadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomTextFormFieldWithLabel(
              label: 'Name',
              hintText: 'Enter your name here...',
              isRequired: true,
            ),
            Row(
              children: [
                CustomText(
                  title: 'Phone Number',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  textColor: AppColors.textLightBlackColor,
                ),
                CustomText(
                  title: '*',
                  textColor: AppColors.red,
                )
              ],
            ),
            SizedBox(
              width: SizeConfig.screenWidth,
              // Ensures the container takes up the full width of its parent
              child: Container(
                width: SizeConfig.screenWidth,
                decoration: BoxDecoration(
                  color: AppColors.lightWhite,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: AppColors.backGroundDarkWhite,
                    width: 1.0,
                  ),
                ),
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: InternationalPhoneNumberInput(
                        onInputChanged: (PhoneNumber number) {},
                        selectorConfig: SelectorConfig(
                          selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                          leadingPadding:
                              0, // Reduces the space between flag and text input
                        ),
                        ignoreBlank: false,
                        autoValidateMode: AutovalidateMode.disabled,
                        initialValue: number,
                        textFieldController: phoneController,
                        inputDecoration: InputDecoration(
                          fillColor: AppColors.lightWhite,
                          filled: true,
                          hintText: "Enter your phone number here...",
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 1, vertical: 1),
                          // Adjust padding as needed
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        formatInput: false,
                        keyboardType: TextInputType.numberWithOptions(
                            signed: true, decimal: false),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            CustomTextFormFieldWithLabel(
              label: 'Abuse Descriptions',
              hintText: 'Describe your abuse experienced here...',
              maxLines: 5,
              isRequired: true,
            ),
            CustomTextFormFieldWithLabel(
              label: 'Address *',
              hintText: 'Add your address here...',
              isRequired: true,
            ),
            CustomTextFormFieldWithLabel(
              label: 'Proof (optional)',
              prefixIcon: Padding(
                padding: const EdgeInsets.all(5),
                child: ImageDisplayWidget(
                  imagePath: Images.file_upload,
                  width: 2,
                  height: 2,
                ),
              ),
              hintText: 'upload proof of abuse here...',
              isRequired: false,
            ),
            CustomText(
              title: "Vocal Message",
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              textColor: AppColors.textLightBlackColor,
            ),
            8.hb,
            Container(
              height: 50.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: const Color(0xFF001E75)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Images.voice_record,
                    width: 20.w,
                    height: 20.h,
                    color: Colors.white,
                  ),
                  6.hb,
                  CustomText(
                    title: "Start record your voice here",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
