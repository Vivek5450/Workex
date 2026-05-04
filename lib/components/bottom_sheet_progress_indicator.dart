import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class BottomSheetProgressIndicator {

  Future<void> show() async {
    await Get.bottomSheet(
      Container(
        height: 50, // Set proper height
        width: double.infinity,
       // padding: const EdgeInsets.all(16), // Add padding
        decoration: const BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)), // Rounded corners
        ),
        child: const Padding(
          padding: EdgeInsets.only(left: 10),
          child: Row(
            mainAxisAlignment:MainAxisAlignment.start,
            children: [
              CircularProgressIndicator(
                color: kDoneButtonColor, // Customize as needed
              ),
              SizedBox(width: 20,),
              AppRegularTextView(text: 'Loading,Please Wait',
              fontSize: 20,
              )
            ],
          ),
        ),
      ),
      isDismissible: false, // Prevent user from dismissing
      enableDrag: false, // Prevent accidental swipe away
    );
  }
}