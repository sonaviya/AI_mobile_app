import 'package:flutter/material.dart';

import '../../on_boarding/widgets/custom_button.dart';

class CustomBottomSheet extends StatelessWidget {
  final double height;
  final String buttonText;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color borderColor;
  final Color buttonBackgroundColor;
  final double borderRadius;

  const CustomBottomSheet({
    Key? key,
    this.height = 60,
    required this.buttonText,
    required this.onPressed,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.grey,
    this.buttonBackgroundColor = Colors.blue,
    this.borderRadius = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(width: 1, color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomButton(
          isLoading: false,
          onPressed: onPressed,
          text: buttonText,
          backgroundColors: buttonBackgroundColor,
          borderRadiusValue: borderRadius,
        ),
      ),
    );
  }
}
