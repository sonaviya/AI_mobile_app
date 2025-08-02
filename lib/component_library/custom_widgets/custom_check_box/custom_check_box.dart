import 'package:flutter/material.dart';
import '../../assets_names/images_names.dart';
import '../../utils/constants/size_config.dart';
import '../image_components/image_display_widget.dart';

///CheckBox button class
///
/// Check box button class is used where we have to show checkBox button with select and unselect functionality.
class CustomCheckBox extends StatefulWidget {
  const CustomCheckBox({Key? key, this.active = true,this.size,
    this.color, this.onTap, this.showRounded = false})
      : super(key: key);
  final bool? active;
  final Function()? onTap;
  final Color? color;
  final bool? showRounded;
  final size;
  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: widget.onTap,
        child: widget.showRounded==true ? ImageDisplayWidget(
          imagePath: widget.active == true ? Images.check_box_checked : Images.check_box_unchecked,
          width: widget.size ?? SizeConfig.screenHeight! / 44,
          height: widget.size ?? SizeConfig.screenHeight! / 44,
          type: 'SVG',
        ) : Icon(
          widget.active == true
              ? Icons.check_box_rounded
              : widget.size != null ? Icons.check_box_outline_blank_outlined : Icons.check_box_outline_blank_outlined,
          size:widget.size?? SizeConfig.screenHeight! / 44,
          color: widget.color??Theme.of(context).primaryColor,
        ));
  }
}
