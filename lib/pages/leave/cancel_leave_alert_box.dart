import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_confirmation_box.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

void showCancelLeave(BuildContext context, LeaveController controller,
    String? id, String? fromDate, String? endDate,
    {bool navigateOnConfirm = false, Widget? nextPageRoute}) {
  controller.getConfirmationAlertText(fromDate, endDate);
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: kWhiteColor,
        content: Text(
            controller.confirmationAlertText.value,
          // (DateTimeUtils().getFormattedDate(inputDate: fromDate, pattern: 'dd MMM yyyy'),DateTimeUtils().getFormattedDate(inputDate: endDate, pattern: 'dd MMM yyyy')),
          style: TextStyle(fontSize: 12, color: kGreyColor5),
        ),
        title:  Obx(
          ()=> Text(
            controller.titleConfirmation.value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
            },
            child:  Text(
             controller.cancelButtonLabel.value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              controller.cancelLeave(id);
                
              if (navigateOnConfirm && nextPageRoute != null) {
                controller.getApplyLeaveAlertLabel(controller.leaveListDetail?.fromDate, controller.leaveListDetail?.endDate);
                showLeaveConfirmationBox(context,controller.cancelLeaveAlertLabel.value);
                  // ({DateTimeUtils().getFormattedDate(inputDate: '${controller.leaveListDetail!.fromDate}', pattern: 'dd MMM, yyyy')},{DateTimeUtils().getFormattedDate(inputDate: '${controller.leaveListDetail!.endDate}', pattern: 'dd MMM yyyy')}));
                Future.delayed(const Duration(seconds: 1), () {
                  Get.off(() => nextPageRoute);
                });
              }
              Utils.showToastMessage(message: controller.cancelLeaveSuccessLabel.value);
            },
            child:  Text(
             controller.labelConfirm.value,
              style: const TextStyle(color: kBlue),
            ),
          )

        ],
      );
    },
  );
}
