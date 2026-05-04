import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

void showMonthYearPickerDialog(BuildContext context, Rx<DateTime> selectedDate) {
  final AttendanceController attendanceController = Get.put(AttendanceController());
  DateTime now = DateTime.now();

  final RxInt selectedYear = selectedDate.value.year.obs;
  final RxInt selectedMonth = selectedDate.value.month.obs;
  final RxBool isSelectingYear = false.obs;
int  currentPage =1;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: kWhiteColor,
        child: Obx(() => SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with Month & Year
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                color: kBlue,
                child: Column(
                  children: [
                    const Text(
                      "Select Month & Year",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: kWhiteColor),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () => isSelectingYear.value = false,
                          child: Text(
                            DateFormat('MMM').format(DateTime(2000, selectedMonth.value)),
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: isSelectingYear.value ? Colors.white.withOpacity(0.7) : kWhiteColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => isSelectingYear.value = true,
                          child: Text(
                            "${selectedYear.value}",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: isSelectingYear.value ? kWhiteColor : Colors.white.withOpacity(0.7),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Conditional UI: Month Grid or Year List
              isSelectingYear.value
                  ? SizedBox(
                height: 220,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 10, // Adjust year range if needed
                  itemBuilder: (context, index) {
                    int year = now.year - 4 + index; // Show past and future years
                    return GestureDetector(
                      onTap: () {
                        selectedYear.value = year;
                        isSelectingYear.value = false;
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,

                        child: Text(
                          "$year",
                          style: TextStyle(
                            fontSize: 20,
                            color: year == selectedYear.value ? kBlue : kTextBlackColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              )
                  : SizedBox(
                height: 220,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 12,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final int month = index + 1;
                    bool isFuture = (selectedYear.value == now.year && month > now.month);

                    return GestureDetector(
                      onTap: isFuture
                          ? () => Utils.showToastMessage(message: "You can't select a future date")
                          : () {
                        selectedMonth.value = month;
                      },
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: month == selectedMonth.value ? kBlue : kWhiteColor,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          DateFormat('MMM').format(DateTime(2000, month)),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: month == selectedMonth.value ? kWhiteColor : kTextBlackColor,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Get.back(),
                    child: const Text("CANCEL", style: TextStyle(color: kBlue, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                  TextButton(
                    onPressed: () {
                      selectedDate.value = DateTime(selectedYear.value, selectedMonth.value);
                      attendanceController.getAttendanceReport(page: currentPage);
                      Get.back();
                    },
                    child: const Text("OK", style: TextStyle(color: kBlue, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        )),
      );
    },
  );
}