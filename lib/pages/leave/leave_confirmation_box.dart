import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';

import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

final LeaveController controller = Get.find<LeaveController>();

void showLeaveConfirmationBox(BuildContext context, String text) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Obx(() => LoadingOverlay(
            showLoader: controller.showLoadingIndicator.value,
            child: AlertDialog(
              backgroundColor: kWhiteColor,
              shape: const BeveledRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.zero)),
              title: Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                      Assets.isCancelLeave,
                      height: 90,
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Close the dialog
                      },
                      icon: const Icon(Icons.close),
                    ),
                  )
                ],
              ),
              content:  Text(
                  text,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          );
    },
  );
}
