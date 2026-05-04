import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_storage/get_storage.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/permission_grant_button.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/leave/apply_leave_response_model.dart';
import 'package:workex_jobs_flutter/model/leave/cancel_leave_response_model.dart';
import 'package:workex_jobs_flutter/model/leave/cancel_leave_response_model.dart'
    as cancel_leave;
import 'package:workex_jobs_flutter/model/leave/leave_config_response_model.dart';
import 'package:workex_jobs_flutter/model/leave/leave_config_response_model.dart'
    as leave_config;
import 'package:workex_jobs_flutter/model/leave/leave_lsiting_response_model.dart';
import 'package:workex_jobs_flutter/model/leave/leave_lsiting_response_model.dart'
    as leave_list;
import 'package:workex_jobs_flutter/pages/leave/apply_leave_view.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_confirmation_box.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_detail_view.dart';
import 'package:workex_jobs_flutter/pages/leave/my_leave_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/staff_dashboard_view.dart';
import 'package:workex_jobs_flutter/repositry/leave/leave_repository.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart' as utils;
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/vernacular_helper.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

//enum LeaveType { paid, unpaid }

class LeaveController extends GetxController {
  RxBool showLoadingIndicator = false.obs;
  RxBool showLeave = true.obs;
  var isReasonValid = true.obs;
  var isStartDateValid = true.obs;
  var isEndDateValid = true.obs;
  var isOptionValid = true.obs;
  var isShowLeaveValid = true.obs;

  var startDate = Rxn<DateTime>();
  var endDate = Rxn<DateTime>();
  RxInt difference = 0.obs;

  Rxn<leave_config.Data> selectedLeaveType =
      Rxn<leave_config.Data>(); // To store selected leave type

  RxList<leave_list.Data> arrLeaveList = <leave_list.Data>[].obs;
  RxList<leave_config.Data> arrLeaveConfig = <leave_config.Data>[].obs;

  RxString selectedOption = ''.obs;

  RxList<cancel_leave.Data> arrCancelLeave = <cancel_leave.Data>[].obs;

  leave_list.Data? leaveListDetail;

  var selectedReason = ''.obs;
  var selectedReasonKey = ''.obs;

  ScrollController scrollController = ScrollController();
  var isLoadingMore = false.obs;
  var hasMoreData = true.obs;
  int currentPage = 1;

  RxString joiningDate = ''.obs;

  final LeaveRepository _repository = LeaveRepository();

  UserPreferencesController userPreferencesController =
      Get.find<UserPreferencesController>();

  final FocusNode otherBoxFocus = FocusNode();

  VernacularHelper? leaveVernacularHelper;
  VernacularHelper? appContentVernacularHelper;

  List<dynamic> leaveDetailList = [];
  List<dynamic> applyLeaveDetail = [];
  List<dynamic> leaveDurationDetail = [];
  List<dynamic> leaveReasonList = [];
  List<dynamic> myLeaveDetailList = [];
  List<dynamic> appContentList = [];

  RxString myLeaveTitle = ''.obs;
  RxString noLeaveText = ''.obs;
  RxString noLeaveErrorText = ''.obs;
  RxString applyLeaveLabel = ''.obs;
  RxString applyLeaveTitle = ''.obs;
  RxString hintStartDate = ''.obs;
  RxString hintEndDate = ''.obs;
  RxString leaveDurationTitle = ''.obs;
  RxString fullDayLabel = ''.obs;
  RxString halfDayLabel = ''.obs;
  RxString leaveTypeTitle = ''.obs;
  RxString leaveReasonTitle = ''.obs;
  RxString leaveNote = ''.obs;
  RxString errorLabelStartDate = ''.obs;
  RxString errorLabelEndDate = ''.obs;
  RxString leaveDurationError = ''.obs;
  RxString leaveTypeError = ''.obs;
  RxString leaveReasonError = ''.obs;
  RxString labelWeeklyOff = ''.obs;
  RxString otherReasonLabel = ''.obs;
  RxString cancelButtonLabel = ''.obs;
  RxString appliedOnLabel = ''.obs;
  RxString approvedLabel = ''.obs;
  RxString rejectedLabel = ''.obs;
  RxString pendingLabel = ''.obs;
  RxString leaveDetailTitle = ''.obs;
  RxString leaveReasonNote = ''.obs;
  RxString titleConfirmation = ''.obs;
  RxString confirmationAlertText = ''.obs;
  RxString labelCancel = ''.obs;
  RxString labelConfirm = ''.obs;
  RxString cancelLeaveSuccessLabel = ''.obs;
  RxString cancelLeaveAlertLabel = ''.obs;
  RxString applyLeaveConfirmationText = ''.obs;
  RxString doneButtonLabel = ''.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    scrollController.addListener(_scrollListener);
    getLeaveDetail();

    ever(userPreferencesController.selectedLocale, (Locale locale) {
      getLeaveDetail();
    });
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 100 &&
        !isLoadingMore.value &&
        hasMoreData.value) {
      isLoadingMore.value = true;
      final nextPage = currentPage + 1;

      // Directly await getLeaveListing without using 'then'
      getLeaveListing(page: nextPage);

      // After the data is fetched, handle the rest
      isLoadingMore.value = false;

      // Check if no data was returned and set hasMoreData to false
      if (arrLeaveList.isEmpty || arrLeaveList.length < (nextPage * 15)) {
        // Assuming page size is 15
        hasMoreData.value = false;
      }
    }
  }

  Future<void> pickDate(BuildContext context, bool isStartDate) async {
    DateTime today = DateTime.now();
    DateTime? tempStart = controller.startDate.value;
    DateTime? tempEnd = controller.endDate.value;
    // Show dialog with Syncfusion date range picker
    await showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          contentPadding: EdgeInsets.zero,
          content: SizedBox(
            height: 400,
            width: double.maxFinite,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  decoration: const BoxDecoration(
                    color: kBlueColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "SELECT LEAVE DATE(S)",
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${DateTimeUtils().getFormattedDate(inputDate: tempStart?.toIso8601String())} - ${DateTimeUtils().getFormattedDate(inputDate: tempEnd?.toIso8601String())}",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                SfDateRangePicker(
                  selectionMode: DateRangePickerSelectionMode.range,
                  initialSelectedRange: PickerDateRange(
                    controller.startDate.value,
                    controller.endDate.value,
                  ),
                  minDate: today,
                  maxDate: DateTime(2101),
                  onSubmit: (value) {
                    if (value is PickerDateRange) {
                      controller.startDate.value = value.startDate!;
                      controller.endDate.value =
                          value.endDate ?? value.startDate!;
                    }
                    Navigator.of(ctx).pop();
                  },
                  onCancel: () => Navigator.of(ctx).pop(),
                  showActionButtons: true,
                  backgroundColor: kWhiteColor,
                  selectionColor: kBlueColor,
                  startRangeSelectionColor: kBlueColor,
                  endRangeSelectionColor: kBlueColor,
                  rangeSelectionColor: kBlueColor.withOpacity(0.2),
                  todayHighlightColor: kBlueColor,
                  monthCellStyle: const DateRangePickerMonthCellStyle(
                    textStyle: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                    todayTextStyle: TextStyle(
                      fontSize: 18, // ⬆️ Increase font size of today's date
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

// Leave Listing
  Future<void> getLeaveListing({required int page}) async {
    try {
      // Start loading indicator
      if (page == 1) {
        showLoadingIndicator.value = true;
      } else {
        isLoadingMore.value = true;
      }

      String empId = await userPreferencesController.getHRMSEmpId();
      final dynamic response = await _repository.getLeaveListing(empId, page);

      LeaveListingResponseModel responseModel =
          LeaveListingResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        if (page == 1) {
          arrLeaveList.clear(); // Clear the list for the first page
        }

        // Assign the new data to the list
        arrLeaveList.addAll(responseModel.data ?? []);

        if (responseModel.data?.isEmpty ?? true) {
          hasMoreData.value = false; // No more data to load
        } else {
          currentPage = page; // Update current page for the next call
        }

        if (kDebugMode) {
          print('arrLeaveList::${arrLeaveList.length}');
        }
      }

      // Hide loading indicator
      showLoadingIndicator.value = false;
      isLoadingMore.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      isLoadingMore.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  bool isSameDate() {
    return startDate.value != null &&
        endDate.value != null &&
        startDate.value!.isAtSameMomentAs(endDate.value!);
  }

//leave config
  Future<void> getLeaveConfig() async {
    try {
      String empId = await userPreferencesController.getHRMSEmpId();
      final dynamic response = await _repository.getLeaveConfig(empId);

      LeaveConfigResponseModel responseModel =
          LeaveConfigResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrLeaveConfig.clear();
        arrLeaveConfig.assignAll(responseModel.data ?? []);

        if (kDebugMode) {
          print('arrLeaveList::${arrLeaveConfig.length}');
        }
      }

      showLoadingIndicator.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  //Cancel Leave
  Future<void> cancelLeave(String? id) async {
    showLoadingIndicator.value = true;
    try {
      final dynamic response = await _repository.cancelLeave(id!);

      CancelLeaveResponseModel responseModel =
          CancelLeaveResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        getLeaveListing(page: currentPage);
      }
      showLoadingIndicator.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  //Bottom Modal Sheet
  // void setReason(String reason) {
  //   selectedReason.value = reason;
  // }

  //Apply Leave

  Future<void> applyLeave() async {
    try {
      String empId = await userPreferencesController.getHRMSEmpId();
      difference.value = DateTimeUtils().calculateDateDifference(
          startDate: startDate.value!, endDate: endDate.value!);
      var data = {
        'description': selectedReason.value,
        'employee_id': empId,
        'end_date': DateTimeUtils().getFormattedDate(
            inputDate: endDate.value.toString(), pattern: 'yyyy-MM-dd'),
        'from_date': DateTimeUtils().getFormattedDate(
            inputDate: startDate.value.toString(), pattern: 'yyyy-MM-dd'),
        'leave_config_id': selectedLeaveType.value!.id!,
        'leave_shift': isSameDate() ? getLeaveShiftDay() : 'FULLDAY',
        'number_of_leave_days': difference.value,
      };
      final dynamic response = await _repository.applyLeave(data);

      ApplyLeaveResponseModel responseModel =
          ApplyLeaveResponseModel.fromJson(response);
      if (responseModel.code == responseSuccess) {
        Get.back(); // Close current screen if necessary
        if (Get.context != null) {
          controller.getApplyLeaveConfirmationText(
              startDate.value.toString(), endDate.value.toString());

          showLeaveConfirmationBox(
            Get.context!,
            controller.applyLeaveConfirmationText.value,
          );
          Future.delayed(const Duration(seconds: 1), () {
            Navigator.of(Get.context!).pop();
            getLeaveListing(page: currentPage);
          });
        }
      } else {
        Utils.showToastMessage(message: responseModel.message ?? '');
      }
      showLoadingIndicator.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> openApplyLeaveView() async {
    // Show loading and fetch leave config
    showLoadingIndicator.value = true;
    await getLeaveConfig();
    // Navigate to ApplyLeave page
    Get.to(const ApplyLeave());
  }

  void clearData() {
    startDate.value = null;
    endDate.value = null;
    selectedReason = ''.obs;
    selectedReasonKey = ''.obs;
    selectedOption = ''.obs;
    isReasonValid.value = true;
    isStartDateValid.value = true;
    isEndDateValid.value = true;
    isOptionValid.value = true;
    isShowLeaveValid.value = true;
  }

  void redirectToLeaveDetailView(leave_list.Data leaveList) {
    leaveListDetail = leaveList;
    Get.to(const LeaveDetailView());
  }

  void redirectToMyLeave() {
    getLeaveListing(page: currentPage);
    Get.to(const MyLeave());
    //Get.to(const NetworkErrorPage());
  }

  void redirectToDashBoardView() {
    Get.to(() => const StaffDashboardView());
  }

  void closeMyLeaveDetail() {
    Get.back();
  }

  String halfDayDateCompare(String? fromDate, String? endDate) {
    String formattedLeaveDuration = fromDate == endDate
        ? DateTimeUtils()
            .getFormattedDate(inputDate: fromDate, pattern: 'dd MMM, yyyy')
        : '${DateTimeUtils().getFormattedDate(inputDate: fromDate, pattern: 'dd MMM, yyyy')} - ${DateTimeUtils().getFormattedDate(inputDate: endDate, pattern: 'dd MMM, yyyy')}';
    return formattedLeaveDuration;
  }

  void validateReason() {
    isReasonValid.value = selectedReason.isNotEmpty;
  }

  void validateStartDate() {
    isStartDateValid.value = startDate.value != null;
  }

  void validateEndDate() {
    isEndDateValid.value = endDate.value != null;
  }

  void validateOption() {
    isOptionValid.value =
        selectedOption.isNotEmpty || (startDate.value != endDate.value);
  }

  void validateShowLeave() {
    isShowLeaveValid.value = selectedLeaveType.value != null;
  }

  void validateAllFields() {
    validateReason();
    validateStartDate();
    validateEndDate();
    validateOption();
    validateShowLeave();

    // Check if all fields are valid
    if (!(isReasonValid.value &&
        isStartDateValid.value &&
        isEndDateValid.value &&
        isOptionValid.value &&
        isShowLeaveValid.value)) {
      print('Please fill in all required fields.');
    } else {
      applyLeave();
    }
  }

  String getLeaveShiftDay() {
    if (selectedOption.value == 'Full Day') {
      return 'FULLDAY';
    } else {
      return 'HALFDAY';
    }
  }

  // // void fetchLeaveReasons() async {
  // //   try {
  // //    final docRef = firebaseDataHelper.getDataFromFile(
  // //       utils.AppConstant.moduleName,
  // //       utils.AppConstant.version,
  // //       utils.AppConstant.fileName,
  // //     );
  // //
  // //     Map<String, dynamic>? keyData = await firebaseDataHelper.fetchKeyData(docRef,);
  // //
  // //     getLeaveReasonData(keyData,  utils.AppConstant.vernacularListLeaveApplyNote);
  // //   } catch (e) {
  // //     print("🚨 Error fetching leave reasons: $e");
  // //   }
  // // }
  //
  // void getLeaveReasonData(Map<String, dynamic>? keyData, String arrayKeyName) {
  //   if (keyData != null && keyData[arrayKeyName] != null) {
  //     final List<dynamic> reasonList = keyData[arrayKeyName];
  //
  //     leaveReason.value = reasonList
  //         .map((item) => Map<String, dynamic>.from(item))
  //         .toList();
  //   } else {
  //     print("❌ '$arrayKeyName' not found in keyData or keyData is null.");
  //   }
  // }

  Future<void> getLeaveDetail() async {
    leaveVernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.leaveContent,
        languageCode:
            userPreferencesController.selectedLocale.value.languageCode);

    if (leaveVernacularHelper != null) {
      final contentMap = await leaveVernacularHelper!.loadModuleContent();
      applyLeaveDetail = contentMap[utils.AppConstant.vernacularApplyLeave];
      getApplyLeaveTitle();
      getHintStartDate();
      getHintEndDate();
      getLeaveDurationTitle();
      getTitleLeaveReason();
      getLeaveNote();
      getErrorLabelStartDate();
      getErrorLabelEndDate();
      getErrorLeaveDuration();
      getErrorLeaveType();
      getErrorLeaveReason();
      getLabelWeeklyOff();
      getOtherReasonLabel();
      leaveDurationDetail =
          contentMap[utils.AppConstant.vernacularLeaveDuration];
      getFullDayLabel();
      getHalfDayLabel();
      final content = contentMap[utils.AppConstant.vernacularMyLeave];
      if (content != null && content is List) {
        leaveDetailList.assignAll(content);
        getTitleMyLeaveTitle();
        getNoLeave();
        getNoLeaveError();
        getApplyLeaveButtonLabel();
        getLeaveTypeTitle();
        getCancelButtonLabel();
        getLabelAppliedOn();
        getLabelApproved();
        getLabelRejected();
        getLabelPending();
        getTitleConfirmation();
        getLabelCancel();
        getAlertLabelConfirm();
        getCancelLeaveSuccessLabel();
      }
      leaveReasonList =
          contentMap[utils.AppConstant.vernacularListLeaveApplyNote];
      myLeaveDetailList =
          contentMap[utils.AppConstant.vernacularModuleLeaveDetail];
      getLeaveDetailTitle();
      getReasonLeaveNote();

      getAppContentData();
    }
  }

  void getTitleMyLeaveTitle() {
    myLeaveTitle.value = leaveVernacularHelper?.getValueForKeyFromList(
            'title_my_leave',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getNoLeave() {
    noLeaveText.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_no_leave',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getNoLeaveError() {
    noLeaveErrorText.value = leaveVernacularHelper?.getValueForKeyFromList(
            'error_no_leave',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getApplyLeaveButtonLabel() {
    applyLeaveLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'button_apply_leave',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getApplyLeaveTitle() {
    applyLeaveTitle.value = leaveVernacularHelper?.getValueForKeyFromList(
            'title_apply_leave',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getHintStartDate() {
    hintStartDate.value = leaveVernacularHelper?.getValueForKeyFromList(
            'hint_start_date',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getHintEndDate() {
    hintEndDate.value = leaveVernacularHelper?.getValueForKeyFromList(
            'hint_end_date',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getLeaveDurationTitle() {
    leaveDurationTitle.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_duration',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getFullDayLabel() {
    fullDayLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'FULLDAY',
            arrLocalMap: leaveDurationDetail) ??
        '';
  }

  void getHalfDayLabel() {
    halfDayLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'HALFDAY',
            arrLocalMap: leaveDurationDetail) ??
        '';
  }

  void getLeaveTypeTitle() {
    leaveTypeTitle.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_type',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getTitleLeaveReason() {
    leaveReasonTitle.value = leaveVernacularHelper?.getValueForKeyFromList(
            'hint_note_optional',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getLeaveNote() {
    leaveNote.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_request_note',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getErrorLabelStartDate() {
    errorLabelStartDate.value = leaveVernacularHelper?.getValueForKeyFromList(
            'error_select_start_date',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getErrorLabelEndDate() {
    errorLabelEndDate.value = leaveVernacularHelper?.getValueForKeyFromList(
            'error_select_end_date',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getErrorLeaveDuration() {
    leaveDurationError.value = leaveVernacularHelper?.getValueForKeyFromList(
            'error_select_duration',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getErrorLeaveType() {
    leaveTypeError.value = leaveVernacularHelper?.getValueForKeyFromList(
            'error_select_type',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getErrorLeaveReason() {
    leaveReasonError.value = leaveVernacularHelper?.getValueForKeyFromList(
            'error_empty_reason',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getLabelWeeklyOff() {
    labelWeeklyOff.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_weekly_off',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getOtherReasonLabel() {
    otherReasonLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'hint_note_apply_leave',
            arrLocalMap: applyLeaveDetail) ??
        '';
  }

  void getCancelButtonLabel() {
    cancelButtonLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'button_cancel_leave',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getLabelAppliedOn() {
    appliedOnLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_applied_on',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getLabelApproved() {
    approvedLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_approved',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getLabelRejected() {
    rejectedLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_rejected',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getLabelPending() {
    pendingLabel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_pending',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getLeaveDetailTitle() {
    leaveDetailTitle.value = leaveVernacularHelper?.getValueForKeyFromList(
            'title_leave_detail',
            arrLocalMap: myLeaveDetailList) ??
        '';
  }

  void getReasonLeaveNote() {
    leaveReasonNote.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_leave_note',
            arrLocalMap: myLeaveDetailList) ??
        '';
  }

  void getConfirmationAlertText(String? fromDate, String? endDate) {
    String? baseText = leaveVernacularHelper?.getValueForKeyFromList(
      'label_cancel_leave_desc_staff',
      arrLocalMap: leaveDetailList,
    );

    if (baseText == null || baseText.isEmpty) {
      confirmationAlertText.value = '';
      return;
    }

    // Remove trailing ? from baseText, if any
    if (baseText.trim().endsWith('?')) {
      baseText =
          baseText.trim().substring(0, baseText.trim().length - 1).trim();
    }

    // Format dates
    String? fromDateFormatted = (fromDate != null && fromDate.isNotEmpty)
        ? DateTimeUtils()
            .getFormattedDate(inputDate: fromDate, pattern: 'dd MMM yyyy')
        : null;

    String? endDateFormatted = (endDate != null && endDate.isNotEmpty)
        ? DateTimeUtils()
            .getFormattedDate(inputDate: endDate, pattern: 'dd MMM yyyy')
        : null;

    // Replace %1$s with fromDate
    if (fromDateFormatted != null) {
      baseText = baseText.replaceAll('%1\$s', fromDateFormatted);
    }

    // Append end date if different
    if (endDateFormatted != null && endDateFormatted != fromDateFormatted) {
      baseText = "$baseText to $endDateFormatted";
    }

    // Add final ?
    baseText = "$baseText?";

    confirmationAlertText.value = baseText;
    print('Alert Text Message ::: ${confirmationAlertText.value}');
  }

  void getTitleConfirmation() {
    titleConfirmation.value = leaveVernacularHelper?.getValueForKeyFromList(
            'label_are_you_sure',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getLabelCancel() {
    labelCancel.value = leaveVernacularHelper?.getValueForKeyFromList(
            'button_cancel',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getAlertLabelConfirm() {
    labelConfirm.value = leaveVernacularHelper?.getValueForKeyFromList(
            'button_confirm',
            arrLocalMap: leaveDetailList) ??
        '';
  }

  void getCancelLeaveSuccessLabel() {
    cancelLeaveSuccessLabel.value = leaveVernacularHelper
            ?.getValueForKeyFromList('message_cancel_leave_success',
                arrLocalMap: leaveDetailList) ??
        '';
  }

  void getApplyLeaveAlertLabel(String? fromDate, String? endDate) {
    String? baseText = leaveVernacularHelper?.getValueForKeyFromList(
      'message_leave_cancelled',
      arrLocalMap: myLeaveDetailList,
    );

    if (baseText == null || baseText.isEmpty) {
      cancelLeaveAlertLabel.value = '';
      return;
    }

    // Format dates
    String? fromDateFormatted = (fromDate != null && fromDate.isNotEmpty)
        ? DateTimeUtils()
            .getFormattedDate(inputDate: fromDate, pattern: 'dd MMM yyyy')
        : null;

    String? endDateFormatted = (endDate != null && endDate.isNotEmpty)
        ? DateTimeUtils()
            .getFormattedDate(inputDate: endDate, pattern: 'dd MMM yyyy')
        : null;

    // Build the replacement string
    String finalDateString = fromDateFormatted ?? '';
    if (endDateFormatted != null && endDateFormatted != fromDateFormatted) {
      finalDateString = "$finalDateString to $endDateFormatted";
    }

    // Replace %1$s with final date string
    baseText = baseText.replaceAll('%1\$s', finalDateString);

    cancelLeaveAlertLabel.value = baseText;
  }

  void getApplyLeaveConfirmationText(String? fromDate, String? endDate) {
    String? baseText = leaveVernacularHelper?.getValueForKeyFromList(
      'label_leave_applied_successfully',
      arrLocalMap: applyLeaveDetail,
    );

    if (baseText == null || baseText.isEmpty) {
      applyLeaveConfirmationText.value = '';
      return;
    }

    // Format dates
    String? fromDateFormatted = (fromDate != null && fromDate.isNotEmpty)
        ? DateTimeUtils()
            .getFormattedDate(inputDate: fromDate, pattern: 'dd MMM yyyy')
        : null;

    String? endDateFormatted = (endDate != null && endDate.isNotEmpty)
        ? DateTimeUtils()
            .getFormattedDate(inputDate: endDate, pattern: 'dd MMM yyyy')
        : null;

    // Build the replacement string
    String finalDateString = fromDateFormatted ?? '';
    if (endDateFormatted != null && endDateFormatted != fromDateFormatted) {
      finalDateString = "$finalDateString to $endDateFormatted";
    }

    // Replace %1$s with final date string
    baseText = baseText.replaceAll('%1\$s', finalDateString);

    applyLeaveConfirmationText.value = baseText;
    print(
        'getApplyLeaveConfirmationText ::: ${applyLeaveConfirmationText.value}');
  }

  Future<void> getAppContentData() async {
    appContentVernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.appContent,
        languageCode:
        userPreferencesController.selectedLocale.value.languageCode);

    if (appContentVernacularHelper != null) {
      final contentMap = await appContentVernacularHelper!.loadModuleContent();
      appContentList = contentMap[utils.AppConstant.vernacularModuleCommonData];
      getButtonDone();
    }
  }

  void getButtonDone() {
   doneButtonLabel.value = appContentVernacularHelper?.getValueForKeyFromList('button_done',
        arrLocalMap: appContentList) ??
        '';
  }

}
