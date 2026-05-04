import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:workex_jobs_flutter/components/cutom_calendar.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class DateTimeUtils {
  String getMonthFirstDate() {
    DateTime now = DateTime.now();
    DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
    String formattedDate = DateFormat('yyyy-MM-dd').format(firstDayOfMonth);
    return formattedDate;
  }

  String getCurrentDate() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    return formattedDate;
  }

  String getCurrentTime() {
    DateTime now = DateTime.now();
    String formattedTime = DateFormat('hh:mm a').format(now).toLowerCase();
    return formattedTime;
  }

  String getFormattedDate({
    required String? inputDate,
    String? pattern,
  }) {
    String formattedDate = '';
    if (inputDate != null) {
      DateTime parsedDate = DateTime.parse(inputDate);
      formattedDate = DateFormat(pattern ?? "dd MMMM, yyyy").format(parsedDate);
    }

    return formattedDate;
  }

  String getFormattedTime({
    required String? inputTime,
    String? pattern,
  }) {
    String formattedTime = '';
    if (inputTime != null) {
      try {
        // Split the time into parts
        List<String> parts = inputTime.split(':');
        int hour = int.parse(parts[0]);
        int minute = int.parse(parts[1]);
        int second = int.parse(parts[2]);

        // Create a DateTime using today's date
        DateTime now = DateTime.now();
        DateTime parsedTime = DateTime(now.year, now.month, now.day, hour, minute, second);

        // Format the time
        formattedTime = DateFormat(pattern ?? "hh:mm a").format(parsedTime).toLowerCase();
      } catch (e) {
        formattedTime = inputTime; // Fallback to original if there's an error
      }
    }
    return formattedTime;
  }

  String getHoursAndMinutesFromMinutes(int? totalMinutes) {
    if (totalMinutes == null || totalMinutes <= 0) return "0 Mins";

    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    String result = '';
    if (hours > 0) result += '$hours Hrs';
    if (hours > 0 && minutes > 0) result += ' ';
    if (minutes > 0) result += '$minutes Mins';

    return result;
  }

  String getWeekday(String? inputDate) {
    if (inputDate == null) return '';
    try {
      DateTime parsedDate = DateTime.parse(inputDate);
      return DateFormat('EEE').format(parsedDate); // e.g., "Mon"
      // return DateFormat('EEEE').format(parsedDate); // e.g., "Monday"
    } catch (e) {
      return '';
    }
  }
  int calculateDateDifference({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    // Calculate difference
    int difference = endDate.difference(startDate).inDays;

    return difference;
  }


  void showDateRangePickerDialog(
      BuildContext context, Rxn<DateTime> startDate, Rxn<DateTime> endDate) {
    DateTime now = DateTime.now();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          backgroundColor: Colors.white,
          child: Obx(() => SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  color: Colors.blue,
                  child: Column(
                    children: [
                      const Text(
                        "Select Leave Date(s)",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            startDate.value != null
                                ? DateFormat('dd MMM').format(startDate.value!)
                                : "Start Date",
                            style: const TextStyle(
                                fontSize: 22, color: Colors.white),
                          ),
                          const Text("  –  ",
                              style: TextStyle(color: Colors.white, fontSize: 22)),
                          Text(
                            endDate.value != null
                                ? DateFormat('dd MMM').format(endDate.value!)
                                : "End Date",
                            style: const TextStyle(
                                fontSize: 22, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 250,
                  child: CustomCalendar(
                    startDate: startDate,
                    endDate: endDate,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text("CANCEL",
                          style: TextStyle(color: Colors.blue, fontSize: 16)),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        // if (startDate.value != null && endDate.value != null) {
                        //   Get.back();
                        // } else {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar(
                        //         content: Text("Please select both start and end dates")),
                        //   );
                        // }
                      },
                      child: const Text("OK",
                          style: TextStyle(color: Colors.blue, fontSize: 16)),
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


}
