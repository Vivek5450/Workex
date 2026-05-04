import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

import '../../../utils/constant/app_constant.dart';

void showClockOutAlertBox(BuildContext context) {
  final DashboardController controller = Get.find<DashboardController>();
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: kWhiteColor,
        content: const Text(
          "Are you sure you want to Clock-Out ?",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text("No", style: TextStyle(color: kTextBlackColor)),
          ),
          TextButton(
            onPressed: () async {
              AppConstant.isRegisterClockIn = true;
              controller.isClockInStarted.value = true;
              if (Platform.isAndroid) {
                // Show bottom sheet and request location permission simultaneously
                PermissionStatus status =
                    await Permission.locationWhenInUse.request();
                if (status.isGranted) {
                   controller.onClockOutTap();
                } else {
                  controller.isClockInStarted.value = false;
                  Get.snackbar(
                    "Permission Denied",
                    "Location access is required to proceed.",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              } else if (Platform.isIOS) {
                bool isGranted =
                    await Utils().checkAndRequestLocationPermission();
                if (isGranted) {
                  controller.onClockOutTap();
                } else {
                  controller.isClockInStarted.value = false;
                  Get.snackbar(
                    "Permission Denied",
                    "Location access is required to proceed.",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              }
              Navigator.of(context).pop();
            },
            child: const Text("Yes", style: TextStyle(color: kBlue)),
          ),
        ],
      );
    },
  );
}
