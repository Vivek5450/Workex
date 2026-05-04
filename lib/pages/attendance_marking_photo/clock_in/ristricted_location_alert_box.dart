import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart';

void showRestrictedLocationAlert() {
  Get.dialog(
    Dialog(
      backgroundColor: kWhiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        clipBehavior: Clip.none, // Allows overflowing widget
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
            // Adjust top padding
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 30), // Space for icon

                // Title
                const AppRegularTextView(
                  text: "Out of restricted location!",
                  textAlign: TextAlign.center,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  textColor: kTextBlackColor,
                ),
                const SizedBox(height: 10),
                // Description
                AppRegularTextView(
                  text: AppConstant.restrictedLocationText,
                  textAlign: TextAlign.center,
                  fontSize: 18,
                  textColor: kGreyColor4,
                  allowEllipsis: false,
                ),
                const SizedBox(height: 20),

                // "Okay" Button
                SizedBox(
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back(); // Close the dialog
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kWhiteColor,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const AppRegularTextView(
                      text: "Okay",
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Positioned Warning Icon
          Positioned(
            top: -30, // Moves icon above the border
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: kOrangeColor, // Alert background color
              ),
              child: const Icon(
                Icons.error_outline,
                color: kWhiteColor,
                size: 40,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
