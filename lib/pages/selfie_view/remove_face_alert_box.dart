import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_confirmation_box.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

void removeFaceAlertBox(BuildContext context, int index) {
  final ProfileController controller = Get.find<ProfileController>();
  final UserPreferencesController userPreferencesController = Get.find<UserPreferencesController>();
  // final DashboardController dashboardController =
  //     Get.find<DashboardController>();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Obx(
            ()=> LoadingOverlay(
          showLoader: controller.showLoadingIndicator.value,
          child: AlertDialog(
            backgroundColor: kWhiteColor,
            content: Text(
              'Are you sure you want to remove the selfie?',
              style: TextStyle(fontSize: 12, color: kGreyColor5),
            ),
            title: const Text(
              'Remove Selfie',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                },
                child: const Text(
                  "Cancel",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(
                onPressed: () {
                  controller.showLoadingIndicator.value = true;
                  final bool hasImage =
                      index < userPreferencesController.arrFaceList.length;
                  if (hasImage) {
                    final faceId = userPreferencesController.arrFaceList[index].id;
                    controller.deleteFace(faceId);
                    print('Delete ID::=> $faceId');
                    Navigator.of(context).pop(); // Close dialog after deleting
                  } else {
                    print('Invalid face data or index');
                  }
                },
                child: const Text(
                  "I'M SURE",
                  style: TextStyle(color: kBlue),
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}
