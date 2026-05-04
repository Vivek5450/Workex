import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class RegisterSelfieBottomSheet extends StatelessWidget {
  final VoidCallback onRegister;
  final VoidCallback onCancel;

  const RegisterSelfieBottomSheet({
    super.key,
    required this.onRegister,
    required this.onCancel,
  });

  void show(BuildContext context) {
    Get.bottomSheet(
      Container(
        height: 150,
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
        decoration: const BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppRegularTextView(
              text: 'Unable to clock in',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              textColor: kTextBlackColor,
            ),
            const SizedBox(height: 8),
            const AppRegularTextView(
              text:
                  'You need to register your selfie first in order to clock in',
              fontSize: 14,
              textColor: kTextBlackColor,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                optionButton(
                  'REGISTER SELFIE',
                  kWhiteColor,
                  kDoneButtonColor,
                  onRegister,
                  kTransparentColor
                ),
                const SizedBox(width: 16),
                optionButton(
                  'CANCEL',
                  kGreyColor5,
                  kWhiteColor,
                  onCancel,
                  kGreyColor5
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
    );
  }

  Widget optionButton(
      String text, Color textColor, Color buttonColor, VoidCallback onPressed, Color? borderColor) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape:  RoundedRectangleBorder(
          side: BorderSide(color: borderColor ?? kTransparentColor),
            borderRadius: const BorderRadius.all(Radius.circular(4))),
        backgroundColor: buttonColor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      onPressed: onPressed,
      child: AppRegularTextView(
        text: text,
        textColor: textColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
