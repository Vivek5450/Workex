import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:workex_jobs_flutter/components/custom_month_year_picker.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/adjust_time/adjust_time_response_model.dart';
import 'package:workex_jobs_flutter/model/attendance_report/attendance_report_response_model.dart'
    as attendance_report;
import 'package:workex_jobs_flutter/model/attendance_report/attendance_report_response_model.dart'
    as attendance_list;
import 'package:workex_jobs_flutter/model/attendance_report/attendance_report_response_model.dart';
import 'package:workex_jobs_flutter/pages/my_attendance/adjust_time_view.dart';
import 'package:workex_jobs_flutter/pages/my_attendance/attendance_detail_view.dart';
import 'package:workex_jobs_flutter/pages/my_attendance/curent_attendance_detail_view.dart';
import 'package:workex_jobs_flutter/repositry/dashboard/dashboard_repostiory.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class AttendanceController extends GetxController {
  Rx<DateTime> selectedDate = DateTime.now().obs;

  RxBool showLoadingIndicator = false.obs;
  final DashboardRepository _repository = DashboardRepository();


  RxString currentDate = ''.obs;
  final DateTimeUtils _dateTimeUtils = DateTimeUtils();
  RxList<attendance_list.Data> arrAttendanceList = <attendance_list.Data>[].obs;

  var clockInTime = ''.obs;
  var clockOutTime = ''.obs;
  TextEditingController clockInController = TextEditingController();
  TextEditingController clockOutController = TextEditingController();

  RxString ledgerLogInId = ''.obs;
  RxString ledgerLogOutId = ''.obs;

  var selectedReason = ''.obs;
  attendance_list.Data? selectedItem;
  var showPresent = false.obs;
  ScrollController scrollController = ScrollController();
  var isLoadingMore = false.obs;
  var hasMoreData = true.obs;
  int currentPage = 1;

  final List<Map<String, String>> arrAdjustClockTime = [
    {
      "key": "FORGOT_ATTENDANCE",
      "value": "Forgot to mark attendance",
      "desc": "I forgot to mark my attendance."
    },
    {
      "key": "BATTERY_DEAD",
      "value": "Phone’s battery was dead",
      "desc": "My phone's battery was dead."
    },
    {
      "key": "NETWORK",
      "value": "Network Problem",
      "desc": "I was in a low network area."
    },
    {"key": "OTHER", "value": "Other", "desc": "Some other reason"}
  ];

  @override
  void onInit() {
    super.onInit();
    hasMoreData.value=true;
    currentPage=1;
    selectedDate.value = DateTime.now();
    getAttendanceReport(page: currentPage);
  }

  Future<void> refreshAttendanceList() async {
    // Example: Reset pagination, clear list, and fetch again
    currentPage = 1;
    hasMoreData.value=true;
    arrAttendanceList.clear();
    await  getAttendanceReport(page: currentPage); // Your API call to get fresh data
  }
  void _scrollListener() {
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 100 &&
        !isLoadingMore.value &&
        hasMoreData.value) {
      isLoadingMore.value = true;
      final nextPage = currentPage + 1;

      getAttendanceReport(page: nextPage).then((newData) {
        if (newData.isEmpty) {
          hasMoreData.value = false;
        }
        isLoadingMore.value = false;
      });
    }
  }
  void closeAttendanceDetailView() {
    selectedItem=null;
    Get.back();
  }

  String get inPunchDistanceErrorMessage {
    if (selectedItem?.attendanceLedgerDetail?.isNotEmpty == true &&
        selectedItem!.attendanceLedgerDetail!.isNotEmpty &&
        selectedItem!.attendanceLedgerDetail![0].distanceMeters != null) {
      return '* Out of attendance location by ${selectedItem!.attendanceLedgerDetail![0].distanceMeters!.round().toStringAsFixed(1)} meters';
    }
    return '';
  }

  String get outPunchDistanceErrorMessage {
    if (selectedItem?.attendanceLedgerDetail?.isNotEmpty == true &&
        selectedItem!.attendanceLedgerDetail!.length > 1 &&
        selectedItem!.attendanceLedgerDetail![1].distanceMeters != null) {
      return '* Out of attendance location by ${selectedItem!.attendanceLedgerDetail![1].distanceMeters!.round().toStringAsFixed(1)} meters';
    }
    return '';
  }

  String getFormattedLastDayOfMonth() {
    DateTime selected = selectedDate.value;
    DateTime lastDay = DateTime(selected.year, selected.month + 1, 0);
    return _dateTimeUtils.getFormattedDate(
      inputDate: lastDay.toIso8601String(),
      pattern: 'dd MMM, yyyy',
    ) ??
        '';
  }

  void setReason(String reason) {
    selectedReason.value = reason;
  }

  void incrementMonth() {
    DateTime current = selectedDate.value;
    int newMonth = current.month + 1;
    int newYear = current.year;

    if (newMonth > 12) {
      newMonth = 1;
      newYear++;
    }

    int lastDay = DateTime(newYear, newMonth + 1, 0).day;
    int newDay = current.day > lastDay ? lastDay : current.day;
    DateTime newDate = DateTime(newYear, newMonth, newDay);

    DateTime now = DateTime.now();
    DateTime currentMonthEnd = DateTime(now.year, now.month, now.day);

    // Prevent future dates
    if (newDate.isAfter(currentMonthEnd)) {
      Utils.showToastMessage(message: "You can't select a future date");
      return;
    }

    selectedDate.value = newDate;

    // ✅ Reset state for new month
    currentPage = 1;
    hasMoreData.value = true;
    arrAttendanceList.clear();
    scrollController.removeListener(_scrollListener);
    scrollController.addListener(_scrollListener);
    getAttendanceReport(page: currentPage);
  }

  void decrementMonth() {
    DateTime current = selectedDate.value;
    int newMonth = current.month - 1;
    int newYear = current.year;

    if (newMonth < 1) {
      newMonth = 12;
      newYear--;
    }

    int lastDay = DateTime(newYear, newMonth + 1, 0).day;
    int newDay = current.day > lastDay ? lastDay : current.day;

    selectedDate.value = DateTime(newYear, newMonth, newDay);


    currentPage = 1;
    hasMoreData.value = true;
    arrAttendanceList.clear();
    scrollController.removeListener(_scrollListener);
    scrollController.addListener(_scrollListener);

    getAttendanceReport(page: currentPage);
  }


  Future<void> pickMonthAndYear(BuildContext context) async {
    showMonthYearPickerDialog(context, selectedDate);
    currentPage = 1;
    hasMoreData.value = true;
    arrAttendanceList.clear();
    scrollController.removeListener(_scrollListener);
    scrollController.addListener(_scrollListener);
    getAttendanceReport(page: currentPage);
  }

// Show attendance history
  Future<List<attendance_list.Data>> getAttendanceReport({required int page}) async {
    showLoadingIndicator.value = true;
    try {
      if (page == 1) {
        showLoadingIndicator.value = true;
      } else {
        isLoadingMore.value = true;
      }
      DateTime selected = selectedDate.value;
      DateTime today = DateTime.now();
      String startDateStr = _dateTimeUtils.getFormattedDate(
        inputDate: DateTime(selected.year, selected.month, 1).toString(),
        pattern: 'yyyy-MM-dd',
      );

      String endDateStr = selected.year == today.year && selected.month == today.month
          ? _dateTimeUtils.getCurrentDate()
          : _dateTimeUtils.getFormattedDate(
        inputDate: DateTime(selected.year, selected.month + 1, 0).toString(),
        pattern: 'yyyy-MM-dd',
      );
      // date range logic...
      final dynamic response = await _repository.getAttendanceReport(
        startDate: startDateStr,
        endDate: endDateStr,
        page: page,
      );

      AttendanceReportResponseModel responseModel =
      AttendanceReportResponseModel.fromJson(response);

      final List<attendance_list.Data> newData = responseModel.data ?? [];

      if (page == 1) {
        arrAttendanceList.clear();
      }

      if (newData.isNotEmpty) {
        arrAttendanceList.addAll(newData);
        currentPage = page; // 👈 maintain correct page
      } else {
        hasMoreData.value = false;
      }
      showLoadingIndicator.value = false;

      return newData;
    } catch (e) {
      NetworkUtils().showAPIErrorMessage(error: e.toString(), showErrorMsg: true);
      return [];
    } finally {
      showLoadingIndicator.value = false;
      isLoadingMore.value = false;
    }
  }



  /// Function to set Clock-In time
  void setClockInTime() async {
    TimeOfDay? pickedTime = await _pickTime(true);
    if (pickedTime != null) {
      String formattedTime = _formatTime(pickedTime);
      clockInTime.value = _formatTime(pickedTime);
      clockInController.text = formattedTime;
    }
  }

  /// Function to set Clock-Out time
  void setClockOutTime(bool isClockIn) async {
    TimeOfDay? pickedTime = await _pickTime(false);
    if (pickedTime != null) {
      String formattedTime = _formatTime(pickedTime);
      clockOutTime.value = formattedTime;
      clockOutController.text = formattedTime;
    }
  }

  /// Helper function to show time picker
  Future<TimeOfDay?> _pickTime(bool isClockIn) async {
    return await showTimePicker(
      helpText: isClockIn ? "Select In-Time" : "Select Out-Time",
      context: Get.context!,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData(
            useMaterial3: false,
            dialogTheme: const DialogTheme(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            colorScheme: const ColorScheme.light(
              primary: kBgTimeColor, // Needle (Clock Hand) Color
              onPrimary: kBgTimeColor, // Text on the header (OK, CANCEL)
              onSurface: kTextBlackColor, // Default text color for numbers
            ),
            dialogBackgroundColor:
                kWhiteColor, // Background color of the dialog

            // Customizing Clock Background
            timePickerTheme: TimePickerThemeData(
              dialBackgroundColor: kGreyColor2,
              dialHandColor: kBgTimeColor,
              dialTextColor: MaterialStateColor.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? kWhiteColor
                    : kTextBlackColor,
              ),

              // Hour & Minute Selection Styling
              hourMinuteColor: MaterialStateColor.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? kTimePickerColor
                    : kGreyColor2,
              ),
              hourMinuteTextColor: MaterialStateColor.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? kBgTimeColor
                    : kTextBlackColor,
              ),

              // AM/PM Styling
              dayPeriodColor: MaterialStateColor.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? kTimePickerColor
                    : kWhiteColor,
              ),
              dayPeriodTextColor: MaterialStateColor.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? kBgTimeColor
                    : kGreyColor5,
              ),
            ),

            // Customizing OK & CANCEL Buttons
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: kBgTimeColor),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  /// Helper function to format time
  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    return DateFormat('hh:mm a')
        .format(DateTime(now.year, now.month, now.day, time.hour, time.minute));
  }

  //adjust Clock time

  Future<void> adjustClockInTime() async {
    try {
      showLoadingIndicator.value = true;

      final Map<String, dynamic> data = {
        "attendance_ledger_id": selectedItem!.id,
        "description": selectedReason.value,
        "meta": [
          {
            "action_time": formatTime(clockInController.value.text) ,
            if(selectedItem!.attendanceLedgerDetail != null)
            "ledger_log_id": selectedItem!.attendanceLedgerDetail![0].id
          },
          {
            "action_time": formatTime(clockOutController.value.text),
            if(selectedItem!.attendanceLedgerDetail != null)
            "ledger_log_id": selectedItem!.attendanceLedgerDetail![1].id
          }
        ]
      };

      final dynamic response = await _repository.adjustClockInTime(data);
      AdjustClockInTimeResponseModel responseModel = AdjustClockInTimeResponseModel.fromJson(response);
      if (responseModel.code == responseSuccess || responseModel.code ==responseSuccess1)  {
        showLoadingIndicator.value =false;
        Get.back();
        showLoadingIndicator.value =true;
        getAttendanceReport(page: currentPage);

      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  @override
  void onClose() {
    clockInTime.value = '';
    clockOutTime.value = '';
    clockInController.clear();
    clockOutController.clear();
    selectedReason.value = ''; // Reset reason if needed
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    super.onClose();
  }

  void redirectToAdjustTimeView(attendance_report.Data attendanceList) {
    selectedItem = attendanceList;
    Get.to(() => const AdjustTimeView());
  }

  void closeAdjustTimeView() {
    selectedItem = null;
    Get.back();
  }

  String formatTime(String timeStr) {
    try {
      timeStr = timeStr.trim(); // Remove extra spaces
      DateTime time = DateFormat("HH:mm").parse(timeStr); // Parse "HH:mm" input
      return DateFormat("HH:mm:ss").format(time); // Convert to "HH:mm:ss"
    } catch (e) {
      return "00:00:00"; // Default fallback in case of an error
    }
  }

  void redirectToAttendanceDetail(attendance_report.Data attendanceList) {
    selectedItem=attendanceList;
    Get.to( ()=>const AttendanceDetailView());
    // getRegularisedAttendanceDetail(attendanceLedgerId: id!);
  }

  String capitalize(String? text) {
    if (text == null || text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  String formatLeaveShift(String? shift) {
    if (shift == null) return '';
    switch (shift.toUpperCase()) {
      case 'FULLDAY':
        return 'Full-day';
      case 'HALFDAY':
        return 'Half-day';
      default:
        return capitalize(shift);
    }
  }
}
