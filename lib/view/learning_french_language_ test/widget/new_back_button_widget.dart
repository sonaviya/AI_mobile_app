import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewBackButtonWidget extends StatelessWidget {
  final Color? iconColor; // Optional icon color
  final VoidCallback? onTap; // Custom action (optional)

  const NewBackButtonWidget({super.key, this.iconColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () => Navigator.pop(context), // Default action: go back
      child: Icon(
        Icons.arrow_back_ios_new_rounded,
        size: 24.w,
        color: iconColor ?? Colors.white, // Default color is black
      ),
    );
  }
}
