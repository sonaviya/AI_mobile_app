import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../component_library/colors/app_colors.dart';
import '../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../component_library/utils/constants/size_config.dart';
import '../support/widgets/custom_text_field_with_label.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  PhoneNumber number = PhoneNumber(isoCode: 'CA');
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: Column(
            children: [
              const AppBarWithArrowIconNew(
                title: "Edit Profile",
                iconShow: true,
              ),
              Expanded(
                child: Column(
                  children: [
                    24.hb,
                    const CustomTextFormFieldWithLabel(
                      label: 'First Name',
                      hintText: 'Enter your name here...',
                      isRequired: true,
                    ),
                    14.hb,
                    const CustomTextFormFieldWithLabel(
                      label: 'Last Name',
                      hintText: 'Enter your name here...',
                      isRequired: true,
                    ),
                    14.hb,
                    Row(
                      children: [
                        CustomText(
                          title: 'Phone Number',
                          fontSize: 14.sp,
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
                                  selectorType:
                                      PhoneInputSelectorType.BOTTOM_SHEET,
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
                                  hintStyle: TextStyle(
                                      color: const Color(0xFF5F6368),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.never,
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 1, vertical: 1),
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
                    14.hb,
                    const CustomTextFormFieldWithLabel(
                      label: 'Email Address',
                      hintText: 'Enter your email here...',
                      isRequired: true,
                    ),
                  ],
                ),
              ),
              AppFilledButton(
                  height: 50.h,
                  width: SizeConfig.screenWidth,
                  radius: 30.r,
                  textColor: AppColors.white,
                  textSize: 14.sp,
                  color: const Color(0xFF001E75),
                  onTap: () {},
                  title: "Save Changes")
            ],
          ),
        ),
      ),
    );
  }
}
