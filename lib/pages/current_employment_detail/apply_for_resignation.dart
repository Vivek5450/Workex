import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/resignation_controller.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/apply_button.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class ApplyForResignation extends StatefulWidget {
  const ApplyForResignation({super.key});

  @override
  State<ApplyForResignation> createState() => _ApplyForResignationState();
}



class _ApplyForResignationState extends State<ApplyForResignation> {
  @override
  void dispose() {
    resigController.clearForm();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    resigController.dateController.text = DateTimeUtils().getFormattedDate(
      inputDate: today.toIso8601String(),
      pattern: 'd MMM,yyyy',
    );
  }

  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: BorderSide(color: kGreyColor5),
  );
  final ResignationController resigController = Get.find<ResignationController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LoadingOverlay(
        showLoader: resigController.showLoadingIndicator.value,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: false,
            title: Obx(
              () => AppRegularTextView(
                text: resigController.titleApplyResignation.value,
                fontSize: 18,
                textColor: kTextBlackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(Icons.close),
              )
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resigController.labelApplyDescResignation.value,
                    style: TextStyle(fontSize: 12.5, color: kGreyColor5),
                  ),
                  const SizedBox(height: 20),
                  buildTextFormField(
                    labelText:
                        resigController.hintChooseReasonResignation.value,
                    icon: Icons.arrow_drop_down,
                    controller: resigController.textController,
                    onTap: showResignationReasonBottomSheet,
                    errorText: resigController.reasonError,
                  ),
                  const SizedBox(height: 20),
                  buildTextFormField(
                    labelText: resigController.hintLastDateResignation.value,
                    icon: Icons.calendar_today_outlined,
                    controller: resigController.dateController,
                    onTap: () => openDatePicker(
                      context: context,
                      controller: resigController.dateController,
                      onChange: resigController.markChangeDetected,
                    ),
                    errorText: resigController.dateError,
                  ),
                  const Spacer(),
                  ApplyButton(
                    label: resigController.buttonSubmitResignation.value,
                    onPressed: () {
                      resigController.showLoadingIndicator.value = true;
                      resigController.validateInputsAndSubmit();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextFormField({
    required String labelText,
    required IconData icon,
    required TextEditingController controller,
    required VoidCallback onTap,
    required RxString errorText,
  }) {
    final hasError = errorText.value.isNotEmpty;
    return TextField(
      controller: controller,
      readOnly: true,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: hasError ? kWarningColor : kGreyColor5),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        errorText: hasError ? errorText.value : null,
        errorStyle: const TextStyle(fontSize: 12),
        suffixIcon: hasError
            ? const Icon(Icons.error_outline, color: Colors.red)
            : Icon(icon),
      ),
      style: const TextStyle(fontSize: 17),
    );
  }

  void showResignationReasonBottomSheet() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SizedBox(
          height: Get.height * 0.6,
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: Get.back,
                    icon: const Icon(Icons.close, size: 30),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    resigController.resignationReasonTitle.value,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Obx(() => Column(
                    children: resigController.resignationLeave.map((reason) {
                      return SizedBox(
                        height: 30,
                        child: RadioListTile<String>(
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 10),
                          dense: true,
                          visualDensity:
                              const VisualDensity(horizontal: -4, vertical: -4),
                          value: reason["key"]!,
                          groupValue: resigController.selectedKey.value,
                          title: Transform.translate(
                            offset: const Offset(-12, 0),
                            child: Text(
                              reason["value"]!,
                              style: const TextStyle(
                                color: kTextBlackColor,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          activeColor: kRedCoral,
                          onChanged: (value) {
                            resigController.selectedKey.value = value!;
                            resigController.selectedValue.value =
                                reason["value"]!;
                            resigController.textController.text =
                                reason["value"]!;
                          },
                        ),
                      );
                    }).toList(),
                  )),
              const Spacer(),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kDoneButtonColor,
                    shape: const BeveledRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  onPressed: Get.back,
                  child: const Text(
                    "DONE",
                    style: TextStyle(color: kWhiteColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void openDatePicker({
    required BuildContext context,
    required TextEditingController controller,
    DateTime? initialDate,
    required VoidCallback onChange,
  }) async {
    DateTime now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 5),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogTheme: const DialogTheme(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            datePickerTheme: DatePickerThemeData(
              shape:
                  const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              headerBackgroundColor: kBlue,
              headerForegroundColor: Colors.white,
              todayBackgroundColor: MaterialStateColor.resolveWith((states) =>
                  states.contains(MaterialState.selected)
                      ? kBlueColor
                      : Colors.transparent),
              dayBackgroundColor: MaterialStateProperty.resolveWith((states) =>
                  states.contains(MaterialState.selected)
                      ? Colors.blue
                      : Colors.transparent),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      controller.text = DateTimeUtils().getFormattedDate(
          inputDate: picked.toIso8601String(), pattern: 'd MMM,yyyy');
      // "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
      onChange();
    }
  }
}
