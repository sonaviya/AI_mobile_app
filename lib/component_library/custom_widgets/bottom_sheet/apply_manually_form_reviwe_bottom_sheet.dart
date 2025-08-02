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
import 'congratulation_cv_submited_bottom_sheet.dart';

class ApplyManuallyFormReviewBottomSheet extends StatefulWidget {
  const ApplyManuallyFormReviewBottomSheet({super.key});

  @override
  _ApplyManuallyFormReviewBottomSheetState createState() =>
      _ApplyManuallyFormReviewBottomSheetState();
}

class _ApplyManuallyFormReviewBottomSheetState
    extends State<ApplyManuallyFormReviewBottomSheet> {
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
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Application review',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Please review your information before submit',
                      fontWeight: FontWeight.w400,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.6),
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),

                  /// Basic Information

                  Container(
                    height: 50.sp,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.lightWhite,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            title: 'Application Information',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColor: AppColors.textLightBlackColor,
                          ),
                          Container(
                            height: 30.sp,
                            width: 80.sp,
                            decoration: BoxDecoration(
                              color: AppColors.textLightBlackColor1
                                  .withOpacity(0.3),
                              borderRadius: BorderRadius.circular(25.sp),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    Images.editOutlineImg,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  4.wb,
                                  CustomText(
                                    title: 'Edit',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    textColor: AppColors.textLightBlackColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Full name',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Harvey Specter',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Email address',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'harveyspecter_official@gmail.com',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Phone number',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: '(+12) - 1267 6734 4319',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Postal address',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'G1K - Quebec City',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),

                  /// Education History

                  Container(
                    height: 50.sp,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.lightWhite,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            title: 'Education history',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColor: AppColors.textLightBlackColor,
                          ),
                          Container(
                            height: 30.sp,
                            width: 80.sp,
                            decoration: BoxDecoration(
                              color: AppColors.textLightBlackColor1
                                  .withOpacity(0.3),
                              borderRadius: BorderRadius.circular(25.sp),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    Images.editOutlineImg,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  4.wb,
                                  CustomText(
                                    title: 'Edit',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    textColor: AppColors.textLightBlackColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Educational institutions',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Quebec university',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Level of education',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Bachelor degree',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Major or field of study',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Computer science',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Graduation date',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: '15 July 2020',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Final GPA',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: '3.80',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 20.sp,
                  ),

                  /// Work History

                  Container(
                    height: 50.sp,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.lightWhite,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            title: 'Working history',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            textColor: AppColors.textLightBlackColor,
                          ),
                          Container(
                            height: 30.sp,
                            width: 80.sp,
                            decoration: BoxDecoration(
                              color: AppColors.textLightBlackColor1
                                  .withOpacity(0.3),
                              borderRadius: BorderRadius.circular(25.sp),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    Images.editOutlineImg,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  4.wb,
                                  CustomText(
                                    title: 'Edit',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    textColor: AppColors.textLightBlackColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Job Titles',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Software engineer',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Companies name',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'ABC LCC Company',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Location',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Montreal City',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Date of start working',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Augustus 2020',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Date of end working',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'September 2021',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Key responsibilities',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title:
                          'Diagnose equipment malfunctions using diagnostic tools and technical manuals.Repair or replace defective parts and components.Perform routine maintenance, including inspections, cleaning, and lubrication.Operate agricultural equipment to test repaired systems.Adhere to safety protocols and regulations.',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: 'Achievement',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.lightBlackColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 5.sp,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: CustomText(
                      title: '-',
                      fontWeight: FontWeight.w500,
                      textColor: AppColors.textLightBlackColor,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.sp,
              ),

              /// Additional Information
              Container(
                height: 50.sp,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.lightWhite,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        title: 'Additional informations',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        textColor: AppColors.textLightBlackColor,
                      ),
                      Container(
                        height: 30.sp,
                        width: 80.sp,
                        decoration: BoxDecoration(
                          color:
                              AppColors.textLightBlackColor1.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(25.sp),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                Images.editOutlineImg,
                                height: 16.h,
                                width: 16.w,
                              ),
                              4.wb,
                              CustomText(
                                title: 'Edit',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                textColor: AppColors.textLightBlackColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(
                height: 10.sp,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: CustomText(
                  title: 'Portfolio link',
                  fontWeight: FontWeight.w500,
                  textColor: AppColors.lightBlackColor1,
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(
                height: 5.sp,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: CustomText(
                  title: 'https://github.abc-xyz-aaa-qqq.com',
                  fontWeight: FontWeight.w400,
                  textColor: AppColors.textLightBlackColor,
                  fontSize: 12.sp,
                ),
              ),
              Container(
                height: 80.sp,
                width: double.infinity,
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomButton(
                        text: "Submit application",
                        borderRadiusValue: 10,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            builder: (context) =>
                                CongratulationCVSubmitedBottomSheet(),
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
                  : SizedBox.shrink()
            ],
          ),
          SizedBox(
            height: 5.sp,
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.lightWhite,
              border: Border.all(
                  color: AppColors.textLightBlackColor1.withOpacity(0.2)),
              borderRadius: BorderRadius.circular(12.sp),
            ),
            child: TextFormField(
              style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textLightBlackColor,
                  fontWeight: FontWeight.w400),
              decoration: InputDecoration(
                fillColor: AppColors.lightWhite,
                filled: true,
                hintText: hintText,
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
