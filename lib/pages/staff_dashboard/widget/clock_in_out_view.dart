import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/components/bottom_sheet_progress_indicator.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/pages/attendance_marking_photo/clock_in/ristricted_location_alert_box.dart';
import 'package:workex_jobs_flutter/pages/attendance_marking_photo/clock_out/clock_out_alert_box.dart';
import 'package:workex_jobs_flutter/pages/my_attendance/attendance_detail_view.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart';
import 'package:workex_jobs_flutter/utils/theme/text_style.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

import '../../../model/attendance_report/attendance_report_response_model.dart'
    as attendance_report;

class ClockInOutView extends StatelessWidget {
  final VoidCallback onClockButtonTap;

  ClockInOutView({
    required this.onClockButtonTap,
    super.key,
  });

  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: kBgCardColor,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildShiftHeader(
                controller.inTime.value, controller.outTime.value),
            const SizedBox(
              height: 18,
            ),
            if (controller.isOnLeave.value)
              onLeaveButton()
              //Todo(Vivek) condition to be checked by Ramu sir
            else if (controller.showRegularizationAttendance)
              const SizedBox.shrink()
            else if (controller.showStatusOnly.value)
                _buildClockInOptions(context)
            else if (controller.allowClockIn.value &&
                controller.showClockCard.value)
              _buildClockInOptions(context)
            else if (controller.disableClockIn.value)
              _buildClockInDisabledView()


          ],
        ),
      ),
    );
  }

  Widget _buildShiftHeader(String startTime, String endTime) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppRegularTextView(
              text: Utils().getCurrentDate(),
              fontWeight: FontWeight.w400,
              textColor: bluishGray,
              fontSize: 13),
          AppRegularTextView(
              text: '${controller.getLabelShiftTiming()} [$startTime - $endTime]',
              fontWeight: FontWeight.w400,
              textColor: bluishGray,
              fontSize: 13),
        ],
      ),
    );
  }

  Widget _buildClockInOptions(BuildContext context) {
    final currentTime = controller.currentTime.value;
    final punches = controller.numberOfTimesPunched.value;

    // First, check if the status-only view should be shown
    if (controller.showStatusOnly.value == true) {
      return Column(
        children: [
          _buildPunchedDetailsView(),
        ],
      );
    }

    // If clock-out is not enabled (false), show the clock-in button
    if (controller.showClockOut.value == false) {
      return _buildClockInButtonView(
        currentTime,
        AppConstant.clockInText,
        kGreenColor,
      );
    }

    // If clock-out is enabled (true), show the clock-out button with details
    return Column(
      children: [
        _buildClockOutButtonView(
          context,
          currentTime,
          AppConstant.clockOutText,
          kWarningColor,
        ),
        const SizedBox(height: 12),
        _buildPunchedDetailsView(),
      ],
    );
  }

  Widget _buildClockInDisabledView() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppRegularTextView(
              text: controller.currentTime.value,
              fontWeight: FontWeight.w500,
              textColor: kTextBlackColor,
              fontSize: 25,
            ),
            clockButtonView(
              onPressed: () {},
              buttonColor: kGreyColor5,
              buttonText: AppConstant.clockInText,
            ),
          ],
        ),
        const SizedBox(
          height: 18,
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 2, right: 2),
            child: Text(
              textAlign: TextAlign.center,
              controller.configMessage.value,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 25,
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildClockOutCardView(
                leadingIcon: Icons.call_received_rounded,
                address: controller.checkInAddress.value.isNotEmpty
                    ? controller.checkInAddress.value
                    : '(not punched)',
                time: controller.checkInActionTime.value.isNotEmpty
                    ? Utils()
                    .convertGmtToIst(controller.checkInActionTime.value)
                    : '___(not punched)',
                leadingIconColor: kGreenColor,
              ),
              const SizedBox(height: 12),
              _buildClockOutCardView(
                leadingIcon: Icons.call_made_rounded,
                address: controller.checkOutAddress.value.isNotEmpty
                    ? controller.checkOutAddress.value
                    : '(not punched)',
                time: controller.checkOutActionTime.value.isNotEmpty
                    ? Utils()
                        .convertGmtToIst(controller.checkOutActionTime.value)
                    : '___(not punched)',
                leadingIconColor: kWarningColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClockInButtonView(
      String currentTime, String buttonText, Color buttonColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppRegularTextView(
          text: currentTime,
          fontSize: 25,
          textColor: kBlueGreyColor4,
        ),
        clockButtonView(
          onPressed: () async {
            AppConstant.isRegisterClockIn = true;
            controller.isClockInStarted.value = true;
            if (Platform.isAndroid) {
              // Show bottom sheet and request location permission simultaneously
              PermissionStatus status =
                  await Permission.locationWhenInUse.request();
              if (status.isGranted) {
                controller.onClockInTap();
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
                controller.onClockInTap();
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
          },
          buttonColor: buttonColor,
          buttonText: buttonText,
        ),
      ],
    );
  }

  Widget _buildClockOutButtonView(BuildContext context, String currentTime,
      String buttonText, Color buttonColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppRegularTextView(
          text: currentTime,
          fontSize: 25,
          textColor: kBlueGreyColor4,
        ),
        clockButtonView(
          onPressed: () {
            showClockOutAlertBox(context);
          },
          buttonColor: buttonColor,
          buttonText: buttonText,
        ),
      ],
    );
  }

  Widget _buildPunchedDetailsView() {
    return GestureDetector(
      onTap: () {
        var id = controller.arrAttendanceReport.first.id; // <-- inside onTap
        if (id != null) {
          controller.redirectToAttendanceDetailView(id);
        } else {
          print('No selected item to redirect');
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            _buildClockOutCardView(
              leadingIcon: Icons.call_received_rounded,
              address: controller.checkInAddress.value.isNotEmpty
                  ? controller.checkInAddress.value
                  : '(not punched)',
              time: controller.checkInActionTime.value.isNotEmpty
                  ? Utils().convertGmtToIst(controller.checkInActionTime.value)
                  : '___(not punched)',
              leadingIconColor: kGreenColor,
            ),
            const SizedBox(height: 12),
            _buildClockOutCardView(
              leadingIcon: Icons.call_made_rounded,
              address: controller.checkOutAddress.value.isNotEmpty
                  ? controller.checkOutAddress.value
                  : '(not punched)',
              time: controller.checkOutActionTime.value.isNotEmpty
                  ? Utils().convertGmtToIst(controller.checkOutActionTime.value)
                  : '___(not punched)',
              leadingIconColor: kWarningColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClockOutCardView({
    required IconData leadingIcon,
    required String time,
    required String address,
    required Color leadingIconColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 6.0),
              child: Icon(
                leadingIcon,
                color: leadingIconColor,
                size: 17,
              ),
            ),
            AppRegularTextView(
              text: time,
              fontWeight: FontWeight.w400,
              fontSize: 12,
              textColor: kGreyColor6,
            ),
          ],
        ),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: kGreyColor5,
              size: 18,
            ),
            AppRegularTextView(
              text: address,
              fontWeight: FontWeight.w400,
              fontSize: 12,
              textColor: kGreyColor6,
            ),
          ],
        )
      ],
    );
  }

  Widget onLeaveButton() {
    return Row(
      children: [
        AppRegularTextView(
          text: controller.currentTime.value,
          fontSize: 25,
          textColor: kBlueGreyColor4,
        ),
        const Spacer(),
        SizedBox(
          height: 35,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: kOrangeColor,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6))),
              onPressed: () {},
              child: const AppRegularTextView(
                text: 'On Leave',
                textColor: kWhiteColor,
                fontSize: 14,
              )),
        ),
      ],
    );
  }
}

Widget clockButtonView({
  required String buttonText,
  required Color buttonColor,
  required VoidCallback onPressed,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 13),
      backgroundColor: buttonColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
    ),
    child: AppRegularTextView(
        text: buttonText,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        textColor: kWhiteColor),
  );
}
