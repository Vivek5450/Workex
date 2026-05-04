import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/resignation/apply_resignation_response_model.dart';
import 'package:workex_jobs_flutter/model/resignation/requested_resignation_detail_response_model.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/current_employment_detail.dart';
import 'package:workex_jobs_flutter/repositry/resignation/resignation_repository.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/vernacular_helper.dart';

import '../utils/constant/app_constant.dart' as utils;

class ResignationController extends GetxController {
  ResignationRepository repository = ResignationRepository();
  RxBool showLoadingIndicator = false.obs;
  final List<Map<String, String>> resignationLeave = [
    {"key": "SWITCHING_COMPANY", "value": "Switching Company"},
    {"key": "PERSONAL_REASON", "value": "Personal Reason"},
    {"key": "BUSINESS_NOT_GOOD", "value": "Business not doing good"},
    {"key": "LESS_SALARY", "value": "Not enough salary"},
    {"key": "OTHER", "value": "Other"},
  ];

  var selectedKey = ''.obs;
  var selectedValue = ''.obs;

  RxBool onDateChange = false.obs;

  RxString resignationStatus = ''.obs;
  RxString lastWorkingDate = ''.obs;

  final reasonError = ''.obs;
  final dateError = ''.obs;

  final TextEditingController textController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  UserPreferencesController userPreferencesController =
      Get.find<UserPreferencesController>();
  VernacularHelper? currentEmploymentDetails;
  VernacularHelper? currentEmploymentVernacularHelper;
  List<dynamic> currentEmploymentList = [];
  List<dynamic> applyResignationList = [];
  List<dynamic> arrayStaffResignationList = [];
  List<dynamic> staffResignationList = [];
  List<dynamic> employeeSalary = [];
  List<dynamic> addExitDetailsList = [];

  RxString currentEmploymentTitle = ''.obs;
  RxString activeLabel = ''.obs;
  RxString departmentLabel = ''.obs;
  RxString employeeCode = ''.obs;
  RxString branchLabel = ''.obs;
  RxString managerLabel = ''.obs;
  RxString hintMonthlySalary = ''.obs;
  RxString crnCode = ''.obs;
  RxString location = ''.obs;
  RxString joiningDate = ''.obs;
  RxString resignation = ''.obs;
  RxString howitworks = ''.obs;
  RxString applyButtonResignation = ''.obs;
  var arrayStaffItem1Resignation = ''.obs;
  var arrayStaffItem2Resignation = ''.obs;
  var arrayStaffItem3Resignation = ''.obs;

  var arrayStaffItem1Text = ''.obs;
  var arrayStaffItem2Text = ''.obs;
  var arrayStaffItem3Text = ''.obs;

  RxString titleApplyResignation = ''.obs;
  RxString labelApplyDescResignation = ''.obs;
  RxString hintChooseReasonResignation = ''.obs;
  RxString hintLastDateResignation = ''.obs;
  RxString buttonSubmitResignation = ''.obs;
  RxString resignationStatusText = ''.obs;
  RxString appliedForResignationText = ''.obs;
  RxString resignationAcceptedText = ''.obs;
  RxString lastWorkingDay = ''.obs;
  RxString errorReasonResignation = ''.obs;
  RxString resignationReasonTitle = ''.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getCurrentEmploymentDetails();
  }

  void markChangeDetected() {
    onDateChange.value = true;
  }

  void clearForm() {
    textController.clear();
    reasonError.value = '';
    dateError.value = '';
    selectedKey.value = '';
    selectedValue.value = '';
  }

  void validateInputsAndSubmit() {
    bool hasReason = textController.text.isNotEmpty;
    bool hasDate = dateController.text.isNotEmpty;

    reasonError.value = hasReason ? '' : errorReasonResignation.value;
    dateError.value = hasDate ? '' : "Select your last working day";

    // Only hit the API if both fields are valid
    if (hasReason && hasDate) {
      applyResignation(); // your API method
    } else {
      showLoadingIndicator.value = false; // just in case loader was on
    }
  }

  Future<void> applyResignation() async {
    // print('api hitted successfulyy......');
    try {
      var data = {
        "last_working_date": DateFormat('yyyy-MM-dd').format(
          DateFormat('d MMM,yyyy').parse(dateController.text),
        ),
        "off_boarding_status": "REQUESTED",
        "reason": selectedKey.value
      };
      final dynamic response = await repository.applyResignation(data: data);
      ApplyResignationResponseModel responseModel =
          ApplyResignationResponseModel.fromJson(response);
      if (responseModel.code == responseSuccess) {
        showLoadingIndicator.value = false;
        Get.to(() => CurrentEmploymentDetail);
        getRequestedResignationDetail();
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> getRequestedResignationDetail() async {
    try {
      showLoadingIndicator.value = true;
      String id = await userPreferencesController.getUserID();

      final dynamic response = await repository.requestResignationDetail(id);

      RequestedResignationDetailResponseModel responseModel =
          RequestedResignationDetailResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        resignationStatus.value = responseModel.data!.offBoardingStatus ?? '';
        lastWorkingDate.value = responseModel.data!.lastWorkingDate ?? '';
        print("Last Working Date: ${lastWorkingDate.value}");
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

  Future<void> getCurrentEmploymentDetails() async {
    currentEmploymentDetails = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.exitContent,
        languageCode:
            userPreferencesController.selectedLocale.value.languageCode);

    if (currentEmploymentDetails != null) {
      final contentMap = await currentEmploymentDetails!.loadModuleContent();
      currentEmploymentList =
          contentMap[utils.AppConstant.vernacularModuleCurrentEmployment];
      applyResignationList =
          contentMap[utils.AppConstant.vernacularModuleApplyResignation];
      arrayStaffResignationList =
          contentMap[utils.AppConstant.vernacularModuleArrayStaffResignation];
      staffResignationList =
          contentMap[utils.AppConstant.vernacularModuleStaffResignation];
      addExitDetailsList =
          contentMap[utils.AppConstant.vernacularModuleAddExitDetails];
      getCurrentEmploymentTitle();
      getActiveLabel();
      getDepartmentLabel();
      getEmployeeCode();
      getBranch();
      getLabelManager();
      getCrnCode();
      getLocation();
      getJoiningDate();
      getTitleResignation();
      getHowItWorks();
      getApplyButtonResignation();
      getArrayStaffItem();
      getTitleApplyResignation();
      getLabelApplyDescResignation();
      getHintChooseReasonResignation();
      getHintLastDateResignation();
      getButtonSubmitResignation();
      getResignationStatus();
      getAppliedForResignation();
      getResignationAcceptedText();
      getErrorReason();
      getLastWorkingDay();
      getCurrentEmployment();
      getResignationTitle();
    }
  }

  void getCurrentEmploymentTitle() {
    currentEmploymentTitle.value = currentEmploymentDetails
            ?.getValueForKeyFromList('title_current_employment',
                arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getActiveLabel() {
    activeLabel.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_active',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getDepartmentLabel() {
    departmentLabel.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_department',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getEmployeeCode() {
    employeeCode.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_emp_code',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getBranch() {
    branchLabel.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_branch',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getLabelManager() {
    managerLabel.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_manager',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getCrnCode() {
    crnCode.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_crn_code',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getLocation() {
    location.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_location',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getJoiningDate() {
    joiningDate.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_joining_date',
            arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getTitleResignation() {
    resignation.value = currentEmploymentDetails?.getValueForKeyFromList(
            'title_resignation',
            arrLocalMap: applyResignationList) ??
        '';
  }

  void getHowItWorks() {
    howitworks.value = currentEmploymentDetails?.getValueForKeyFromList(
            'label_how_it_works',
            arrLocalMap: applyResignationList) ??
        '';
  }

  void getApplyButtonResignation() {
    applyButtonResignation.value = currentEmploymentDetails
            ?.getValueForKeyFromList('button_apply_resignation',
                arrLocalMap: applyResignationList) ??
        '';
  }

  void getArrayStaffItem() {
    final item1 = arrayStaffResignationList.firstWhere(
      (item) => item['key'] == 'item_1',
      orElse: () => {},
    );
    arrayStaffItem1Text.value =
        currentEmploymentDetails?.getValueForKeyFromList(
              'item_1',
              arrLocalMap: arrayStaffResignationList,
            ) ??
            '';
    arrayStaffItem1Resignation.value = item1['desc'] ?? '';

    final item2 = arrayStaffResignationList.firstWhere(
      (item) => item['key'] == 'item_2',
      orElse: () => {},
    );
    arrayStaffItem2Text.value =
        currentEmploymentDetails?.getValueForKeyFromList(
              'item_2',
              arrLocalMap: arrayStaffResignationList,
            ) ??
            '';
    arrayStaffItem2Resignation.value = item2['desc'] ?? '';

    final item3 = arrayStaffResignationList.firstWhere(
      (item) => item['key'] == 'item_3',
      orElse: () => {},
    );
    arrayStaffItem3Text.value =
        currentEmploymentDetails?.getValueForKeyFromList(
              'item_3',
              arrLocalMap: arrayStaffResignationList,
            ) ??
            '';
    arrayStaffItem3Resignation.value = item3['desc'] ?? '';
  }

  void getTitleApplyResignation() {
    titleApplyResignation.value = currentEmploymentDetails
            ?.getValueForKeyFromList('title_apply_resignation',
                arrLocalMap: staffResignationList) ??
        '';
  }

  void getLabelApplyDescResignation() {
    labelApplyDescResignation.value = currentEmploymentDetails
            ?.getValueForKeyFromList('label_apply_resignation_desc',
                arrLocalMap: staffResignationList) ??
        '';
  }

  void getHintChooseReasonResignation() {
    hintChooseReasonResignation.value =
        currentEmploymentDetails?.getValueForKeyFromList('hint_choose_reason',
                arrLocalMap: staffResignationList) ??
            '';
  }

  void getHintLastDateResignation() {
    hintLastDateResignation.value =
        currentEmploymentDetails?.getValueForKeyFromList('hint_last_date',
                arrLocalMap: staffResignationList) ??
            '';
  }

  void getButtonSubmitResignation() {
    buttonSubmitResignation.value =
        currentEmploymentDetails?.getValueForKeyFromList('button_submit',
                arrLocalMap: staffResignationList) ??
            '';
  }

  void getResignationStatus() {
    resignationStatusText.value = currentEmploymentDetails
            ?.getValueForKeyFromList('label_resignation_status',
                arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getAppliedForResignation() {
    appliedForResignationText.value = currentEmploymentDetails
            ?.getValueForKeyFromList('label_applied_resignation',
                arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getResignationAcceptedText() {
    resignationAcceptedText.value = currentEmploymentDetails
            ?.getValueForKeyFromList('label_resignation_accepted',
                arrLocalMap: currentEmploymentList) ??
        '';
  }

  void getLastWorkingDay() {
    String template = currentEmploymentDetails?.getValueForKeyFromList(
            'label_last_date',
            arrLocalMap: currentEmploymentList) ??
        '';

    if (template == null || template.isEmpty) {
      lastWorkingDay.value = '';
      return;
    }

    String? formattedLastWorkingDate =
        (lastWorkingDate.value != null && lastWorkingDate.value.isNotEmpty)
            ? DateTimeUtils().getFormattedDate(
                inputDate: lastWorkingDate.value,
                // likely an ISO string like '2024-05-28T00:00:00Z'
                pattern: 'd MMM,yyyy' ?? '')
            : '';
    lastWorkingDay.value =
        template.replaceAll('%1\$s', formattedLastWorkingDate ?? '');
  }

  void getErrorReason() {
    errorReasonResignation.value =
        currentEmploymentDetails?.getValueForKeyFromList('error_select_reason',
                arrLocalMap: staffResignationList) ??
            '';
  }

  void getResignationTitle() {
    resignationReasonTitle.value =
        currentEmploymentDetails?.getValueForKeyFromList('hint_choose_reason',
            arrLocalMap: addExitDetailsList) ??
            '';
  }

  Future<void> getCurrentEmployment() async {
    currentEmploymentVernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.appContent,
        languageCode:
            userPreferencesController.selectedLocale.value.languageCode);

    if (currentEmploymentVernacularHelper != null) {
      final contentMap =
          await currentEmploymentVernacularHelper!.loadModuleContent();
      employeeSalary = contentMap[utils.AppConstant.vernacularModuleCommonData];
      getHintMonthlySalary();
    }
  }

  void getHintMonthlySalary() {
    hintMonthlySalary.value = currentEmploymentVernacularHelper
            ?.getValueForKeyFromList('label_monthly_salary',
                arrLocalMap: employeeSalary) ??
        '';
  }
}
