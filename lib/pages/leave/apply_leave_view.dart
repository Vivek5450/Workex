import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:workex_jobs_flutter/components/custom_radio_button.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/model/leave/leave_config_response_model.dart';
import 'package:workex_jobs_flutter/pages/leave/custom_button_apply.dart';
import 'package:workex_jobs_flutter/pages/leave/my_leave_view.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/theme/navigator.dart';
import 'package:get/get.dart';

class ApplyLeave extends StatefulWidget {
  const ApplyLeave({super.key});

  @override
  State<ApplyLeave> createState() => _ApplyLeaveState();
}

class _ApplyLeaveState extends State<ApplyLeave> {
  final LeaveController controller = Get.find<LeaveController>();

  @override
  void initState() {
    controller.clearData();
    //controller. fetchLeaveReasons();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back, color: kWhiteColor),
        ),
        backgroundColor: kBlue,
        title: Obx(
          () => Text(
            controller.applyLeaveTitle.value,
            style: const TextStyle(
                color: kWhiteColor, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: Obx(() {
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: controller.scrollController,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildDateBox(context, controller.hintStartDate.value, true),
                    const SizedBox(height: 16),
                    buildDateBox(context, controller.hintEndDate.value, false),
                    weeklyLeaveDateCheck(),
                    const SizedBox(height: 20),
                    leaveDurationRadio(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(controller.leaveTypeTitle.value,
                              style: TextStyle(color: kGreyColor5)),
                        ),
                        const SizedBox(width: 10),
                        errorLeaveType(),
                      ],
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.arrLeaveConfig.length,
                      itemBuilder: (context, index) {
                        return leaveTypeRadio(controller.arrLeaveConfig[index]);
                      },
                    ),
                    const SizedBox(height: 20),
                    buildReasonBox(),
                    const SizedBox(height: 10),
                    buildOtherReasonBox(),
                    Text(
                      controller.leaveNote.value,
                      style: TextStyle(
                        color: kGreyColor5,
                        fontStyle: FontStyle.italic,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: CustomButtonApply(
                onPressed: () => controller.validateAllFields(),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget buildDateBox(BuildContext context, String label, bool isStartDate) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => controller.pickDate(context, isStartDate),
          child: Obx(() {
            String dateText = isStartDate
                ? (controller.startDate.value != null
                    ? DateFormat('dd MMM, yyyy')
                        .format(controller.startDate.value!)
                    : label)
                : (controller.endDate.value != null
                    ? DateFormat('dd MMM, yyyy')
                        .format(controller.endDate.value!)
                    : label);

            return Container(
              padding: const EdgeInsets.all(8),
              width: double.infinity,
              height: 55,
              decoration: BoxDecoration(
                border: Border.all(
                  color: isStartDate
                      ? (controller.isStartDateValid.value
                          ? kGreyColor5
                          : kWarningColor)
                      : (controller.isEndDateValid.value
                          ? kGreyColor5
                          : kWarningColor),
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      dateText,
                      style: TextStyle(
                        color: isStartDate
                            ? (controller.isStartDateValid.value
                                ? (controller.startDate.value != null
                                    ? kTextBlackColor
                                    : kGreyColor5)
                                : kWarningColor)
                            : (controller.isEndDateValid.value
                                ? (controller.endDate.value != null
                                    ? kTextBlackColor
                                    : kGreyColor5)
                                : kWarningColor),
                        fontSize: 16,
                      ),
                    ),
                  ),
                  (isStartDate && !controller.isStartDateValid.value) ||
                          (!isStartDate && !controller.isEndDateValid.value)
                      ? const Icon(Icons.error_outline, color: kWarningColor)
                      : const Icon(Icons.calendar_today),
                ],
              ),
            );
          }),
        ),
        Obx(() => isStartDate
            ? (!controller.isStartDateValid.value
                ? Padding(
                    padding: const EdgeInsets.only(top: 8, left: 10),
                    child: Text(
                      controller.errorLabelStartDate.value,
                      style:
                          const TextStyle(color: kWarningColor, fontSize: 12),
                    ),
                  )
                : const SizedBox.shrink())
            : (!controller.isEndDateValid.value
                ? Padding(
                    padding: const EdgeInsets.only(top: 8, left: 10),
                    child: Text(
                      controller.errorLabelEndDate.value,
                      style:
                          const TextStyle(color: kWarningColor, fontSize: 12),
                    ),
                  )
                : const SizedBox.shrink())),
      ],
    );
  }

  Widget buildReasonBox() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() => TextFormField(
              readOnly: true,
              onTap: _showReasonSheet,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: controller.isReasonValid.value
                        ? kTextBlackColor
                        : kWarningColor,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: controller.isReasonValid.value
                        ? kGreyColor5
                        : kWarningColor,
                  ),
                ),
                hintText: controller.selectedReason.isEmpty
                    ? controller.leaveReasonTitle.value
                    : controller.selectedReason.value,
                hintStyle: TextStyle(
                  color: controller.isReasonValid.value
                      ? kGreyColor5
                      : kWarningColor,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: controller.isReasonValid.value
                        ? kGreyColor5
                        : kWarningColor,
                  ),
                ),
                suffixIcon: controller.isReasonValid.value
                    ? null
                    : const Icon(Icons.error_outline, color: kWarningColor),
              ),
            )),
        Obx(() => controller.isReasonValid.value
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.only(top: 8, left: 10),
                child: Text(
                  controller.leaveReasonError.value,
                  style: const TextStyle(color: kWarningColor, fontSize: 12),
                ),
              )),
      ],
    );
  }

  Future _showReasonSheet() {
    return Get.bottomSheet(
      isDismissible: false,
      Obx(() {
        if (controller.leaveReasonList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return Container(
          decoration: const BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.close,
                        size: 30,
                        color: kGreyColor5,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        controller.leaveReasonTitle.value,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              ListView(
                shrinkWrap: true,
                children: controller.leaveReasonList.map((reason) {
                  final key = reason['key']?.toString() ?? '';
                  final value = reason['value']?.toString() ?? '';
                  return RadioListTile<String>(
                    visualDensity:
                        const VisualDensity(vertical: -4, horizontal: -4),
                    activeColor: kDoneButtonColor,
                    title: Text(value),
                    value: value,
                    groupValue: controller.selectedReason.value,
                    onChanged: (val) {
                      controller.selectedReason.value = val!;
                      controller.selectedReasonKey.value = key;
                    },
                  );
                }).toList(),
              ),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kDoneButtonColor,
                    shape: const BeveledRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.zero),
                    ),
                  ),
                  onPressed: () {
                    Get.back(); // Close sheet
                  },
                  child: Text(
                    controller.doneButtonLabel.value,
                    style: const TextStyle(color: kWhiteColor),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget buildOtherReasonBox() {
    return controller.selectedReasonKey.value == 'OTHER'
        ? Padding(
            padding: const EdgeInsets.only(top: 10),
            child: TextFormField(
              focusNode: controller.otherBoxFocus,
              onTap: () {
                Future.delayed(const Duration(milliseconds: 300), () {
                  const extraScroll = 8 + 00.0;
                  final max =
                      controller.scrollController.position.maxScrollExtent +
                          extraScroll;
                  controller.scrollController.jumpTo(max);
                });
              },
              decoration: InputDecoration(
                labelText: controller.otherReasonLabel.value,
                labelStyle: const TextStyle(color: kBlueColor),
                focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: kBlueColor)),
                border: const OutlineInputBorder(),
              ),
            ),
          )
        : const SizedBox.shrink();
  }

  Widget leaveTypeRadio(Data leaveConfig) {
    return Obx(() => CustomRadioButton<Data>(
          value: leaveConfig,
          groupValue: controller.selectedLeaveType.value,
          onChanged: (value) {
            controller.selectedLeaveType.value = value;
          },
          label: leaveConfig.name ?? '',
          activeColor: kBlueColor,
          inactiveColor: kGreyColor5,
          labelColor: kBlueGreyColor3,
        ));
  }

  Widget leaveDurationRadio() {
    return Obx(() => Column(
          children: [
            if (controller.isSameDate())
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          controller.leaveDurationTitle.value,
                          style: TextStyle(
                            color: kGreyColor5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      errorLeaveDuration(),
                    ],
                  ),
                  const SizedBox(height: 8),
                  CustomRadioButton<String>(
                    value: controller.fullDayLabel.value,
                    groupValue: controller.selectedOption.value,
                    onChanged: (value) {
                      controller.selectedOption.value = value!;
                    },
                    label: controller.fullDayLabel.value,
                    activeColor: kBlueColor,
                    inactiveColor: kGreyColor5,
                    labelColor: kGreyColor5,
                  ),
                  const SizedBox(height: 8),
                  CustomRadioButton<String>(
                    value: controller.halfDayLabel.value,
                    groupValue: controller.selectedOption.value,
                    onChanged: (value) {
                      controller.selectedOption.value = value!;
                    },
                    label: controller.halfDayLabel.value,
                    activeColor: kBlueColor,
                    inactiveColor: kGreyColor5,
                    labelColor: kGreyColor5,
                  ),
                  const SizedBox(height: 20),
                ],
              )
            else
              const SizedBox.shrink(),
          ],
        ));
  }

  Widget weeklyLeaveDateCheck() {
    return Column(
      children: [
        if (controller.startDate.value?.weekday == DateTime.sunday ||
            controller.endDate.value?.weekday == DateTime.sunday)
          Text(
            controller.labelWeeklyOff.value,
            style: TextStyle(
                fontSize: 13, color: kGreyColor5, fontStyle: FontStyle.italic),
          )
        else
          const SizedBox.shrink()
      ],
    );
  }

  Widget errorLeaveType() {
    return Obx(() => controller.isShowLeaveValid.value
        ? const SizedBox.shrink()
        : Expanded(
            child: Text(
              controller.leaveTypeError.value,
              style: const TextStyle(color: kWarningColor, fontSize: 12),
            ),
          ));
  }

  Widget errorLeaveDuration() {
    return Obx(() => controller.isOptionValid.value
        ? const SizedBox.shrink()
        : Expanded(
            child: Text(
              controller.leaveDurationError.value,
              style: const TextStyle(color: kWarningColor, fontSize: 12),
            ),
          ));
  }
}
