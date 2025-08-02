import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';

import '../../assets_names/images_names.dart';
import '../../utils/constants/constants.dart';
import '../image_components/image_display_widget.dart';
class CustomDropDown extends StatefulWidget {
  CustomDropDown(
      {Key? key,
        this.items,
        this.icon = "",
        this.showTitle,
        this.onChanged,
        this.title,
        this.selectedValue,
        this.showOutLine=false,
        this.hintText,
        this.onTap,
        this.hintTextColor,
        this.showAsUnderLine,
        this.borderRadius,
        this.arrowColor,

        this.width,
        this.validator})
      : super(key: key);
  final List<String>? items;
  final String? icon, selectedValue, hintText;
  final Widget? title;
  final bool? showTitle;
  final bool? showAsUnderLine;
  final bool? showOutLine;
  final Color? hintTextColor;
  final Color? arrowColor;
  final Function(String?)? onChanged;
  final double? width;
  final double? borderRadius;
  final void Function()? onTap;
  final String? Function(String? val)? validator;

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Column(
            children: [
              widget.title!,
              SizedBox(
                height: SizeConfig.screenHeight! / 150,
              ),
            ],
          ),
        Container(
          width:  widget.width ?? SizeConfig.screenWidth!,
          decoration: BoxDecoration(
            borderRadius: (widget.showAsUnderLine ?? false)
                ? null
                : BorderRadius.circular(widget.borderRadius ?? 10),
            color: (widget.showAsUnderLine ?? false)
                ? Colors.transparent
                : AppColors.backGroundWhite,
            border:
            widget.showOutLine==true?
            Border.all(color: AppColors.fadedTextColor)
                :
            (widget.showAsUnderLine ?? false)
                ? Border(
                bottom: BorderSide(
                  color: AppColors.extraLightFadedTextColor,
                ))
                : null,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal:
                (widget.showAsUnderLine ?? false) ? 0 : pageSidePadding),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                widget.icon != ""
                    ? Padding(
                  padding: EdgeInsets.only(
                      right: SizeConfig.screenWidth! / 30),
                  child: SvgPicture.asset(widget.icon!),
                )
                    : Container(),
                Expanded(
                  child: SizedBox(
                    width: SizeConfig.screenWidth!/2,
                    child: DropdownButtonHideUnderline(
                      child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          border: InputBorder.none, // Hide the underline
                        ),
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 20,
                          color: widget.arrowColor ?? AppColors.black,
                        ),
                        validator: widget.validator,
                        items: widget.items!.map((String value) {
                          return DropdownMenuItem<String>(
                              value: value,
                              child: Container(
                                width: SizeConfig.screenWidth!/3.2,
                                child: CustomText(
                                  decrease: 2,
                                  title: value,
                                  overflow: TextOverflow.ellipsis,

                                ),
                              ));
                        }).toList(),
                        value: widget.selectedValue,
                        hint: CustomText(
                          decrease: 2,
                          title: widget.hintText ?? "",
                          fontWeight: FontWeight.w400,
                          textColor: widget.hintTextColor ?? AppColors.textLightBlackColor.withOpacity(0.6),
                        ),
                        onChanged: widget.onChanged!,
                        onTap: widget.onTap,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
