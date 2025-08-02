import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProgressBar extends StatefulWidget {
  int? remainingTime;
  int? totalTime;

  CustomProgressBar({super.key, this.remainingTime, this.totalTime});

  @override
  _CustomProgressBarState createState() => _CustomProgressBarState();
}

class _CustomProgressBarState extends State<CustomProgressBar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(66.0),
              child: LinearProgressIndicator(
                value: widget.remainingTime!.toDouble() /
                    widget.totalTime!.toDouble(),
                backgroundColor: const Color(0xFFEEEEEE),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFF6949FF)),
                minHeight: 18.h,
              ),
            ),
            // Display percentage
            Positioned(
              right: 10, // Adjust to place inside the progress bar
              child: Text(
                "${(widget.remainingTime! ).toInt()}", // Percentage
                style: TextStyle(
                  fontSize: 8.0.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
