import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/pages/leave/cancel_leave_alert_box.dart';
import 'package:workex_jobs_flutter/pages/leave/custom_button_apply.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';
import 'package:workex_jobs_flutter/model/leave/leave_lsiting_response_model.dart';

class MyLeave extends StatefulWidget {
  const MyLeave({super.key});

  @override
  State<MyLeave> createState() => _MyLeaveState();
}

class _MyLeaveState extends State<MyLeave> {
  final LeaveController controller = Get.put(LeaveController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: kBlue,
        titleSpacing: 0,
        leading: GestureDetector(
          onTap: controller.redirectToDashBoardView,
          child: const Icon(Icons.arrow_back, color: kWhiteColor),
        ),
        title: Obx(
          () => AppRegularTextView(
            text: controller.myLeaveTitle.value,
            textColor: kWhiteColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Obx(
        () => LoadingOverlay(
          showLoader: controller.showLoadingIndicator.value,
          child: controller.arrLeaveList.isNotEmpty
              ? Column(
                  children: [
                    Expanded(
                      child: Obx(
                        () => ListView.builder(
                          controller: controller.scrollController,
                          // Ensure you have a scroll controller
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          itemCount: controller.arrLeaveList.length + 1,
                          // +1 for the loading indicator
                          itemBuilder: (context, index) {
                            if (index < controller.arrLeaveList.length) {
                              return _leaveCard(controller.arrLeaveList[index]);
                            } else {
                              return Obx(
                                () => controller.isLoadingMore.value
                                    ? const Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Center(
                                            child: CircularProgressIndicator()),
                                      )
                                    : const SizedBox.shrink(),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: CustomButtonApply(
                        onPressed: () {
                          controller.openApplyLeaveView();
                        },
                      ),
                    )
                  ],
                )
              : _noLeaveUI(),
        ),
      ),
    );
  }

  Widget _leaveCard(Data leave) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      child: GestureDetector(
        onTap: () => controller.redirectToLeaveDetailView(leave),
        child: Card(
          color: kApplyCardColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          // elevation: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Container(
                      width: 80,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: leave.approvalStatus == 'APPROVED'
                            ? kGreenColor
                            : leave.approvalStatus == 'PENDING'
                                ? kOrangeColor
                                : kWarningColor,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(6),
                          bottomRight: Radius.circular(6),
                        ),
                      ),
                      child: AppRegularTextView(
                        text: leave.approvalStatus == 'APPROVED'
                            ? controller.approvedLabel.value
                            : leave.approvalStatus == 'PENDING'
                                ? controller.pendingLabel.value
                                : controller.rejectedLabel.value,
                        textAlign: TextAlign.center,
                        textColor: kWhiteColor,
                        fontSize: 10,
                        bottomMargin: 2,
                      )),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Row(
                  children: [
                    Expanded(
                      flex: 7,
                      child: _infoRow(
                          controller.leaveDurationTitle.value,
                          controller.halfDayDateCompare(
                              leave.fromDate, leave.endDate)),
                    ),
                    const Spacer(),
                    Expanded(
                      flex: 4,
                      child: _infoRow(
                        controller.leaveTypeTitle.value,
                        '${leave.leaveShift == 'FULLDAY' ? controller.fullDayLabel.value : controller.halfDayLabel.value}${leave.leaveConfig?.name != null ? ' | ${leave.leaveConfig!.name}' : ''}',
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: AppRegularTextView(
                        text:
                            '${controller.appliedOnLabel.value}: ${DateTimeUtils().getFormattedDate(inputDate: leave.createdAt, pattern: 'dd MMM, yyyy') ?? "N/A"}',
                        textColor: kTextBlackColor,
                        fontStyle: FontStyle.italic,
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    cancelButton(
                        leave.id, leave.fromDate, leave.endDate, leave),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppRegularTextView(
          text: label,
          textColor: kTextBlackColor,
          fontSize: 13,
          fontWeight: FontWeight.w300,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF465477),
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ],
    );
  }

  Widget cancelButton(
      String? id, String? fromDate, String? endDate, Data leave) {
    if (leave.approvalStatus == 'APPROVED' ||
        leave.approvalStatus == 'REJECTED') {
      return const SizedBox.shrink();
    } else {
      return SizedBox(
        width: 130,
        height: 25,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: kWhiteColor,
            foregroundColor: kWarningColor,
            side: const BorderSide(color: kWarningColor),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
          onPressed: () =>
              showCancelLeave(context, controller, id, fromDate, endDate),
          child: Text(controller.cancelButtonLabel.value,
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      );
    }
  }

  Widget _noLeaveUI() {
    return Obx(
      () => Column(
        children: [
          const Spacer(), // Pushes everything down to center
          Image.asset(Assets.isCalendar, height: 100),
          const SizedBox(height: 5),
          Text(
            controller.noLeaveText.value,
            style: const TextStyle(
                color: kSecondaryDarkColor,
                fontWeight: FontWeight.bold,
                fontSize: 19),
          ),
          Text(
            controller.noLeaveErrorText.value,
            style: const TextStyle(fontSize: 12),
          ),
          const Spacer(), // Pushes the button to the bottom
          CustomButtonApply(
            onPressed: () {
              controller.openApplyLeaveView();
            },
          ),
          const SizedBox(height: 20), // Add space from bottom if needed
        ],
      ),
    );
  }
}
