import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class AdjustTimeView extends StatefulWidget {
  const AdjustTimeView({super.key});

  @override
  State<AdjustTimeView> createState() => _AdjustTimeViewState();
}

class _AdjustTimeViewState extends State<AdjustTimeView> {
  final AttendanceController controller = Get.find<AttendanceController>();

  @override
  void initState() {
    controller.onClose();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          centerTitle: false,
          leading: IconButton(
              onPressed: () {
               controller.closeAdjustTimeView();
              },
              icon: const Icon(
                Icons.arrow_back,
                color: kWhiteColor,
              )),
          titleSpacing: 0,
          backgroundColor: kBlue,
          title: const Text(
            'Adjust Clock-Time',
            style: TextStyle(color: kWhiteColor, fontSize: 18),
          ),
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildBox(
                    controller.clockInController,
                    controller.setClockInTime,
                    (controller.selectedItem!.attendanceLedgerDetail != null &&
                            controller
                                .selectedItem!.attendanceLedgerDetail!.isNotEmpty)
                        ? (controller.selectedItem!.attendanceLedgerDetail![0]
                                        .actionTime !=
                                    null &&
                                controller
                                    .selectedItem!
                                    .attendanceLedgerDetail![0]
                                    .actionTime!
                                    .isNotEmpty)
                            ? Utils().convertGmtToIst(controller.selectedItem!
                                .attendanceLedgerDetail![0].actionTime!)
                            : 'Clock-In'
                        : 'Clock-In',
                  ),
                  _buildBox(
                    controller.clockOutController,
                    () => controller.setClockOutTime(false),
                    (controller.selectedItem!.attendanceLedgerDetail != null &&
                            controller
                                .selectedItem!.attendanceLedgerDetail!.isNotEmpty)
                        ? (controller.selectedItem!.attendanceLedgerDetail![1]
                                        .actionTime !=
                                    null &&
                                controller
                                    .selectedItem!
                                    .attendanceLedgerDetail![1]
                                    .actionTime!
                                    .isNotEmpty)
                            ? Utils().convertGmtToIst(controller.selectedItem!
                                .attendanceLedgerDetail![1].actionTime!)
                            : 'Clock-Out'
                        : 'Clock-Out',
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 19),
                child: Text('Add Reason'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(children: [
                  ...controller.arrAdjustClockTime.map((reason) {
                    return buildRadioListTile(
                        title: reason["value"]!, value: reason["key"]!);
                  }).toList(),
                  const SizedBox(
                    height: 20,
                  ),
                  controller.selectedReason.value == 'OTHER'
                      ? buildTextBox()
                      : const SizedBox.shrink()
                ]),
              ),
              const Spacer(),
              Align(alignment: Alignment.bottomCenter, child: _submitButton())
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBox(TextEditingController textController, VoidCallback onTap,
      String initialValue) {
    if (textController.text.isEmpty) {
      textController.text = initialValue;
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: SizedBox(
        height: 50,
        width: 150,
        child: TextFormField(
          controller: textController,
          readOnly: true,
          // Prevents manual input
          onTap: onTap,
          // Opens time picker
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
              color: kGreyColor5,
            )),
            border:
                OutlineInputBorder(borderSide: BorderSide(color: kGreyColor5)),
            suffixIcon:
                Icon(Icons.keyboard_arrow_down_outlined, color: kGreyColor5),
          ),
          style: TextStyle(
            color:
                textController.text.isEmpty ? kTextBlackColor : kTextBlackColor,
          ),
        ),
      ),
    );
  }

  Widget buildRadioListTile({
    required String title,
    required String value,
  }) {
    return Obx(
      () => SizedBox(
        height: 30,
        child: RadioListTile<String>(
          title: Transform.translate(
            offset: const Offset(-10, 0),
            // Moves text closer to the radio button
            child: Text(
              title,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          value: value,
          groupValue: controller.selectedReason.value,
          onChanged: (String? newValue) {
            controller.selectedReason.value = newValue!;
            print(controller.selectedReason.value);
          },
          activeColor: kBlue,
          contentPadding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact, // Selected radio button color
        ),
      ),
    );
  }

  Widget buildTextBox() {
    return const TextField(
      decoration: InputDecoration(
        hintText: "Enter your reason",
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _submitButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: SizedBox(
        height: 45,
        width: MediaQuery.of(context).size.width,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                backgroundColor: kGreenColor),
            onPressed: () {
              controller.adjustClockInTime();
            },
            child: const Text(
              'SUBMIT',
              style: TextStyle(color: kWhiteColor),
            )),
      ),
    );
  }
}
