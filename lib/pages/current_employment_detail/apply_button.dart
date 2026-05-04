// File: components/apply_resignation_button.dart

import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class ApplyButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final Color backgroundColor;
  final Size size;
  final TextStyle? textStyle;

  const ApplyButton({
    super.key,
    required this.onPressed,
    this.label = 'APPLY FOR RESIGNATION',
    this.backgroundColor = kApplyButtonGreen,
    this.size = const Size(395, 50),
    this.textStyle = const TextStyle(
      color: kWhiteColor,
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          fixedSize: size,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        onPressed: onPressed,
        child: Text(label, style: textStyle),
      ),
    );
  }
}
