import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../view/on_boarding/widgets/custom_button.dart';
import '../../assets_names/images_names.dart';
import '../../utils/constants/constants.dart';
import '../custom_check_box/custom_check_box.dart';
import '../drop_down/custom_drop_down.dart';
import '../image_components/image_display_widget.dart';
import 'apply_manually_form_reviwe_bottom_sheet.dart';
import 'congratulation_cv_submited_bottom_sheet.dart';

class ApplyManuallyFormBottomSheet extends StatefulWidget {
  const ApplyManuallyFormBottomSheet({super.key});

  @override
  _ApplyManuallyFormBottomSheetState createState() =>
      _ApplyManuallyFormBottomSheetState();
}

class _ApplyManuallyFormBottomSheetState
    extends State<ApplyManuallyFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _graduationDateController =
      TextEditingController();
  final TextEditingController _employmentStartDateController =
      TextEditingController();
  final TextEditingController _employmentEndDateController =
      TextEditingController();

  String? _levelOfEducation; // or any value from your items

  String? _jobTitle;

  final TextEditingController phoneController = TextEditingController();
  String initialCountry = 'CA'; // Default to Canada
  PhoneNumber number = PhoneNumber(isoCode: 'CA');

  DateTime? selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
      });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Container(
          padding: EdgeInsets.only(top: pageSidePadding + pageSidePadding),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          )),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(pageSidePadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(),
                    CustomText(
                      title: "Apply for Software Engineer",
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.textLightBlackColor,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: ImageDisplayWidget(
                        imagePath: Images.crossIconWithCircleBorder,
                        height: 25.sp,
                        width: 25.sp,
                      ),
                    ),
                  ],
                ),
              ),

              //Basic Information Section
              Padding(
                padding: EdgeInsets.all(pageSidePadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      title: 'Application Information',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                    ),
                    SizedBox(
                      height: 5.sp,
                    ),
                    CustomText(
                      title: 'Please provide your personal details',
                      fontWeight: FontWeight.w400,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.6),
                      fontSize: 12.sp,
                    ),
                    _buildTextFormField(
                        label: 'Full Name',
                        hintText: 'Enter your full name here...',
                        isRequired: true),
                    _buildTextFormField(
                        label: 'Email Address',
                        hintText: 'Enter your email address here...',
                        isRequired: true),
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
                    Container(
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: AppColors.lightWhite,
                        border: Border.all(
                            color: AppColors.textLightBlackColor1
                                .withOpacity(0.2)),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: InternationalPhoneNumberInput(
                              textStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.textLightBlackColor,
                                  fontWeight: FontWeight.w400),
                              onInputChanged: (PhoneNumber number) {},
                              selectorConfig: const SelectorConfig(
                                selectorType:
                                    PhoneInputSelectorType.BOTTOM_SHEET,
                              ),
                              ignoreBlank: false,
                              autoValidateMode: AutovalidateMode.disabled,
                              initialValue: number,
                              textFieldController: phoneController,
                              inputDecoration: InputDecoration(
                                contentPadding: EdgeInsets.all(10.w),
                                hintStyle: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.textLightBlackColor,
                                    fontWeight: FontWeight.w400),
                                fillColor: AppColors.lightWhite,
                                filled: true,
                                hintText: "Enter your phone number here...",
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.never,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: BorderSide.none),
                              ),
                              formatInput: false,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      signed: true, decimal: false),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildTextFormField(
                        label: 'Postal Address',
                        hintText: 'Enter your postal address here...',
                        isRequired: true),
                  ],
                ),
              ),

              _simpleContainer(),
              Padding(
                padding: EdgeInsets.all(pageSidePadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          title: 'Education History',
                          fontSize: 14.sp,
                          textColor: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        ImageDisplayWidget(
                          imagePath: Images.plus_icon_with_accent_container,
                          height: 25.sp,
                          width: 25.sp,
                        )
                      ],
                    ),
                    CustomText(
                      title: 'Please provide your education history details',
                      textColor: AppColors.textLightBlackColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                    _buildTextFormField(
                        label: 'Educational Institutions',
                        hintText: 'Enter your educational institutions here...',
                        isRequired: true),
                    CustomDropDown(
                      items: const [
                        'High School',
                        'Bachelor',
                        'Master',
                        'PHD',
                        'Other'
                      ],
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomText(
                            title: "Level of Education",
                            fontSize: 12.sp,
                            textColor: AppColors.textLightBlackColor,
                            fontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            title: '*',
                            textColor: AppColors.red,
                          )
                        ],
                      ),
                      showTitle: true,
                      showAsUnderLine: false,
                      selectedValue: _levelOfEducation,
                      hintText: "Enter your level of education....",
                      onChanged: (value) {
                        _levelOfEducation = value;
                        setState(() {});
                      },
                    ),
                    _buildTextFormField(
                        label: 'Major or Field of Study',
                        hintText: 'Enter your major or field of study here...',
                        isRequired: true),
                    Row(
                      children: [
                        CustomText(
                          title: "Graduation Date",
                          fontSize: 12.sp,
                          textColor: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        CustomText(
                          title: '*',
                          textColor: AppColors.red,
                        )
                      ],
                    ),
                    SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: AbsorbPointer(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.lightWhite,
                            border: Border.all(
                                color: AppColors.textLightBlackColor1
                                    .withOpacity(0.2)),
                            borderRadius: BorderRadius.circular(10.sp),
                          ),
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: 'Enter your graduation date here...',
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  height: 5.sp,
                                  width: 5.sp,
                                  child: Image.asset(Images.date_picker),
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor:
                                  AppColors.lightWhite, // Light grey background
                            ),
                            controller: TextEditingController(
                              text: selectedDate != null
                                  ? DateFormat('dd/MM/yyyy')
                                      .format(selectedDate!)
                                  : '',
                            ),
                          ),
                        ),
                      ),
                    ),
                    _buildTextFormField(
                        label: 'Final GPA',
                        hintText: 'Enter your final GPA study here...',
                        isRequired: true),
                  ],
                ),
              ),
              _simpleContainer(),
              Padding(
                padding: EdgeInsets.all(pageSidePadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          title: 'Work History',
                          textColor: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                        ),
                        SizedBox(
                          height: 5.sp,
                        ),
                        ImageDisplayWidget(
                          imagePath: Images.plus_icon_with_accent_container,
                          height: 25.sp,
                          width: 25.sp,
                        )
                      ],
                    ),
                    CustomText(
                      title: 'Please provide your work history details',
                      textColor: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                    _buildTextFormField(
                        label: 'Job Titles',
                        hintText: 'Enter your job title here...',
                        isRequired: true),
                    _buildTextFormField(
                        label: 'Companies Name',
                        hintText: 'Enter your company name here...',
                        isRequired: true),
                    _buildTextFormField(
                        label: 'Location',
                        hintText: 'Enter your company location here...',
                        isRequired: true),
                    SizedBox(
                      width: SizeConfig.screenWidth! / 1,
                      height: 80.sp,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      CustomText(
                                        title: "Date of Employment",
                                        fontSize: 12.sp,
                                        textColor:
                                            AppColors.textLightBlackColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      CustomText(
                                        title: '*',
                                        textColor: AppColors.red,
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => _selectDate(context),
                                    child: AbsorbPointer(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.lightWhite,
                                          border: Border.all(
                                              color: AppColors
                                                  .textLightBlackColor1
                                                  .withOpacity(0.2)),
                                          borderRadius:
                                              BorderRadius.circular(10.sp),
                                        ),
                                        child: TextFormField(
                                          decoration: InputDecoration(
                                            hintText: 'Start',
                                            contentPadding:
                                                EdgeInsets.only(top: 10),
                                            prefixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: SizedBox(
                                                height: 10.sp,
                                                width: 10.sp,
                                                child: Image.asset(
                                                    Images.date_picker),
                                              ),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.sp),
                                              borderSide: BorderSide.none,
                                            ),
                                            filled: true,
                                            fillColor: AppColors.lightWhite,
                                          ),
                                          controller: TextEditingController(
                                            text: selectedDate != null
                                                ? DateFormat('dd/MM/yyyy')
                                                    .format(selectedDate!)
                                                : '',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 5.sp),
                          Expanded(
                            child: Column(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      CustomText(
                                        title: "Date of Employment",
                                        fontSize: 12.sp,
                                        textColor:
                                            AppColors.textLightBlackColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      CustomText(
                                        title: '*',
                                        textColor: AppColors.red,
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => _selectDate(context),
                                    child: AbsorbPointer(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.lightWhite,
                                          border: Border.all(
                                              color: AppColors
                                                  .textLightBlackColor1
                                                  .withOpacity(0.2)),
                                          borderRadius:
                                              BorderRadius.circular(10.sp),
                                        ),
                                        child: TextFormField(
                                          decoration: InputDecoration(
                                            hintText: 'End',
                                            contentPadding:
                                                EdgeInsets.only(top: 10),
                                            prefixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: SizedBox(
                                                height: 10.sp,
                                                width: 10.sp,
                                                child: Image.asset(
                                                    Images.date_picker),
                                              ),
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.sp),
                                              borderSide: BorderSide.none,
                                            ),
                                            filled: true,
                                            fillColor: AppColors.lightWhite,
                                          ),
                                          controller: TextEditingController(
                                            text: selectedDate != null
                                                ? DateFormat('dd/MM/yyyy')
                                                    .format(selectedDate!)
                                                : '',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    Row(
                      children: [
                        CustomCheckBox(
                          active: true,
                          color: AppColors.lightFadedTextColor,
                        ),
                        CustomText(
                          title: 'Still working in this company',
                          fontSize: 12.sp,
                          textColor: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.sp,
                    ),
                    _buildTextFormField(
                        label: 'Key Responsibilities',
                        hintText:
                            'Explain your key responsibilities or job task here...',
                        isRequired: true,
                        maxLines: 10),
                    _buildTextFormField(
                        label: 'Achievements',
                        hintText: 'Enter your working achievement here...',
                        isRequired: false),
                  ],
                ),
              ),
              _simpleContainer(),
              Padding(
                padding: EdgeInsets.all(pageSidePadding),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          title: 'Portfolio',
                          fontSize: 14.sp,
                          textColor: AppColors.textLightBlackColor,
                          fontWeight: FontWeight.w500,
                        ),
                        ImageDisplayWidget(
                          imagePath: Images.plus_icon_with_accent_container,
                          height: 25.sp,
                          width: 25.sp,
                        )
                      ],
                    ),
                    CustomText(
                      title: 'You can add the additional information',
                      textColor: AppColors.textLightBlackColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                    ),
                    20.hb,
                    _buildTextFormField(
                        label: 'Portfolio Link',
                        hintText: 'Enter your portfolio link here...',
                        isRequired: false),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                child: CustomButton(
                  height: 50.sp,
                  text: "Review",
                  borderRadiusValue: 10,
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) =>
                          const ApplyManuallyFormReviewBottomSheet(),
                    );
                  },
                  textColor: AppColors.white,
                  borderColor: AppColors.textLightBlackColor1,
                  backgroundColors: AppColors.textLightBlackColor1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _simpleContainer() {
    return Container(
      width: SizeConfig.screenWidth,
      height: 12.sp,
      color: AppColors.lightWhite,
    );
  }

  Widget _buildTextFormField({
    String? label,
    String? hintText,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool? isRequired,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomText(
                title: label,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                textColor: AppColors.textLightBlackColor,
              ),
              isRequired == true
                  ? CustomText(
                      title: '*',
                      textColor: AppColors.red,
                    )
                  : const SizedBox.shrink()
            ],
          ),
          SizedBox(
            height: 5.sp,
          ),
          Container(
            height: 45.h,
            decoration: BoxDecoration(
              color: AppColors.lightWhite,
              border: Border.all(
                  color: AppColors.textLightBlackColor1.withOpacity(0.2)),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: TextFormField(
              style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textLightBlackColor,
                  fontWeight: FontWeight.w400),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(10.w),
                fillColor: AppColors.lightWhite,
                filled: true,
                hintText: hintText,
                hintStyle: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF717273),
                    fontWeight: FontWeight.w400),
                floatingLabelBehavior: FloatingLabelBehavior.never,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none),
              ),
              keyboardType: keyboardType,
              // validator: (value) {
              //   if (value!.isEmpty) return 'Your email';
              //   return null;
              // },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDatePickerFormField(
      String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          suffixIcon: Icon(Icons.calendar_today),
        ),
        readOnly: true,
        onTap: () {
          // _selectDate(context, controller);
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please select a date';
          }
          return null;
        },
      ),
    );
  }
}
