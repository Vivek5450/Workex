import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:workex_jobs_flutter/components/register_selfie_bottom_sheet.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';

import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/model/attendance_report/attendance_report_response_model.dart'
    as attendance_report;
import 'package:workex_jobs_flutter/model/attendance_shift/attendance_shift_response_model.dart';
import 'package:workex_jobs_flutter/model/attendance_shift/attendance_shift_response_model.dart'
    as attendance_shift;
import 'package:workex_jobs_flutter/model/company_details/market_palace_company_details_response_model.dart';
import 'package:workex_jobs_flutter/model/dashboard/staff_basic_detail_response_model.dart';
import 'package:workex_jobs_flutter/model/dashboard/staff_home_page_summary_response_model.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/register_face_response_model.dart'
    as register_face;
import 'package:workex_jobs_flutter/model/file_upload/file_model.dart';
import 'package:workex_jobs_flutter/model/hrms_login/hrms_login_response_model.dart';
import 'package:workex_jobs_flutter/model/late_fine_list/late_fine_list_response_model.dart';
import 'package:workex_jobs_flutter/model/mark_attendance/mark_attendance_response_model.dart';
import 'package:workex_jobs_flutter/model/mark_atttendance.dart';
import 'package:workex_jobs_flutter/model/over_time_list/over_time_list_response_model.dart';
import 'package:workex_jobs_flutter/model/staff_invitation/accept_staff_invitation_response_model.dart';
import 'package:workex_jobs_flutter/model/switch_user_role/switch_user_role_response_model.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/single_photo_upload_response_model.dart';
import 'package:workex_jobs_flutter/pages/attendance_marking_photo/clock_in/face_marking_attendance.dart';
import 'package:workex_jobs_flutter/pages/attendance_marking_photo/clock_in/ristricted_location_alert_box.dart';
import 'package:workex_jobs_flutter/pages/my_attendance/attendance_detail_view.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_loading_view/profile_loading_view.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/selfie_register_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/staff_dashboard_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/home_view.dart';
import 'package:workex_jobs_flutter/repositry/dashboard/dashboard_repostiory.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/jwt_utils.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/single_photo_upload_response_model.dart'
    as single_photo;
import 'package:workex_jobs_flutter/utils/vernacular_helper.dart';
import '../data/response/status.dart';
import '../model/dashboard/staff_basic_detail_response_model.dart' as staffData;
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart' as utils;
// import '../utils/constant/app_constant.dart' as utils;

class DashboardController extends GetxController {
  RxBool showLoadingIndicator = false.obs;
  RxInt countdown = 3.obs;
  RxBool hasSwiped = false.obs;
  RxBool showSwipeView = true.obs;
  RxBool isCameraInitializing = true.obs;
  RxBool faceInsideBox = false.obs;
  RxBool isCountdownRunning = false.obs;

  RxBool showSelfieDashboardCard = false.obs;

  RxList<register_face.Data> arrRegisterFace = <register_face.Data>[].obs;
  final DashboardRepository _repository = DashboardRepository();
  UserPreferencesController userPreferences =
      Get.find<UserPreferencesController>();

  RxList<Roles> arrRoleList = <Roles>[].obs;
  RxList<Roles> arrPendingRoleList = <Roles>[].obs;

  RxList<attendance_report.Data> arrAttendanceReport =
      <attendance_report.Data>[].obs;
  attendance_report.Data? selectedItem;

  RxList<staffData.Data> employeeData = <staffData.Data>[].obs;
  RxInt roleSelectedIndex = RxInt(-1);

  RxList<attendance_shift.Data> arrAttendanceShift =
      <attendance_shift.Data>[].obs;

  RxString selectedCompanyName = 'test'.obs;
  RxString selectedRoleName = 'staff Account'.obs;
  RxString selectedRoleId = ''.obs;
  RxString userProfilePic = ''.obs;

  RxString joiningDate = ''.obs;
  RxString crnNo = ''.obs;
  RxString inTime = ''.obs;
  RxString outTime = ''.obs;

  RxBool allowClockIn = false.obs;
  RxString configMessage = ''.obs;
  RxInt numberOfTimesPunched = 0.obs;

  var shiftDate = ''.obs;
  var clockEnableTime = ''.obs;

  Timer? timer;

  RxString currentTime = ''.obs;

  RxString checkInAddress = ''.obs;
  RxString checkInActionTime = ''.obs;
  RxString checkOutAddress = ''.obs;
  RxString checkOutActionTime = ''.obs;

  //Attendance Config

  RxBool allowSelfAttendance = false.obs;

  RxBool isPhotoAttendanceConfig = false.obs;

  RxBool isLocationAttendanceConfig = false.obs;

  RxBool isFaceRegistered = false.obs;
  RxBool showRegisterSelfieMsg = false.obs;

  RxBool isCrnEnabled = false.obs;

  RxInt currentIndex = 0.obs;
  RxBool isOnLeave = false.obs;
  RxBool isOffDay = false.obs;

  RxBool isClockInStarted = false.obs;
  RxList<single_photo.Data> arrSinglePhoto = <single_photo.Data>[].obs;
  single_photo.Data? singlePhoto;

  RxBool showClockCard = true.obs;
  RxBool showClockOut = false.obs;
  RxBool disableClockIn = false.obs;
  RxBool showStatusOnly = false.obs;
  bool showRegularizationAttendance = false;

  RxBool regularizationAttendance = false.obs;

  VernacularHelper? vernacularHelper;
  VernacularHelper? staffVernacularHelper;

  List<dynamic> roleLoading = [];
  List<dynamic> vernacularStaffDetails = [];
  List<dynamic> vernacularBottomMenu = [];

  RxString myLeaveTitle=''.obs;

  @override
  void onInit() {
    super.onInit();

    fetchCachedUserProperties();
    getEmployeeBasicDetails();
    userPreferences.startPolling();
    getVernacularDetails();

    ever(userPreferences.selectedLocale, (Locale locale) {
      getVernacularDetails();
    });
  }

  @override
  void onClose() {
    debugPrint("🔥 DashboardController onClose called");
    timer?.cancel();
    super.onClose();
  }

  void startTimer() {
    if (timer != null && timer!.isActive) {
      timer!.cancel();
    }
    updateCurrentTime();
    timer = Timer.periodic(
        const Duration(seconds: utils.AppConstant.currentTimeTimer), (_) {
      updateCurrentTime();
    });
  }

  void updateCurrentTime() {
    currentTime.value =
        DateTimeUtils().getCurrentTime(); // Update the observable
  }

  Future<void> getEmployeeBasicDetails() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getStaffBasicDetails();

      StaffBasicDetailsResponseModel responseModel =
          StaffBasicDetailsResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        employeeData.value = [responseModel.data!];
        extractStaffDetails(responseModel);

        getStaffHomePageSummary();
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

  void extractStaffDetails(StaffBasicDetailsResponseModel responseModel) {
    extractEmployeeDetails(responseModel);
    extractAttendanceConfig(responseModel);
  }

  void extractEmployeeDetails(StaffBasicDetailsResponseModel responseModel) {
    joiningDate.value =
        Utils().formatDate(responseModel.data?.basicDetails?.joiningDate ?? '');

    crnNo.value = responseModel.data?.attendanceConfig?.crn ?? '';

    String startGmtTime = '${responseModel.data?.attendanceConfig?.inTime}';
    String endGmtTime = '${responseModel.data?.attendanceConfig?.outTime}';
    inTime.value = Utils().convertGmtToIst(startGmtTime);
    outTime.value = Utils().convertGmtToIst(endGmtTime);

    userPreferences
        .setUserProfilePic(responseModel.data?.basicDetails?.ppUrl ?? '');
    userPreferences
        .setUserGender(responseModel.data?.basicDetails?.user?.gender ?? '');
    userPreferences.setUserDesignation(
        responseModel.data?.basicDetails?.designation?.name ?? '');
    userPreferences
        .setEmployeeId(responseModel.data?.basicDetails?.user?.id ?? '');
  }

  Future<void> getStaffHomePageSummary() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getStaffHomePageSummary();

      StaffHomePageSummaryResponseModel responseModel =
          StaffHomePageSummaryResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        userPreferences
            .setHasUploadedDocument(responseModel.data?.hasUploadedDocuments);
        listPendingUserRole(
          employmentStaus: AppConstant.empStatusPending,
          hrmsRole: AppConstant.hrmsRole,
        );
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

  Future<void> fetchMarketPlaceCompanyDetails({
    required String employmentStaus,
    String? hrmsRole,
  }) async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getMarketPlaceCompanyDetails(
        employmentStatus: employmentStaus,
        hrmsRole: null,
      );

      MarketPalaceCompanyDetailsResponseModel responseModel =
          MarketPalaceCompanyDetailsResponseModel.fromJson(response);

      showLoadingIndicator.value = false;
      if (responseModel.code == responseSuccess) {
        arrRoleList.clear();
        arrRoleList.assignAll(responseModel.data?.roles ?? []);

        getUpdatedSelectedRoleIndex();
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> listPendingUserRole({
    required String employmentStaus,
    String? hrmsRole,
  }) async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getMarketPlaceCompanyDetails(
        employmentStatus: employmentStaus,
        hrmsRole: hrmsRole,
      );

      MarketPalaceCompanyDetailsResponseModel responseModel =
          MarketPalaceCompanyDetailsResponseModel.fromJson(response);

      showLoadingIndicator.value = false;
      if (responseModel.code == responseSuccess) {
        getAttendanceReport();

        arrPendingRoleList.clear();
        arrPendingRoleList.assignAll(responseModel.data?.roles ?? []);
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> getAttendanceReport() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getAttendanceReport(
        startDate: DateTimeUtils().getMonthFirstDate(),
        endDate: DateTimeUtils().getCurrentDate(),
        page: 1,
      );

      attendance_report.AttendanceReportResponseModel responseModel =
          attendance_report.AttendanceReportResponseModel.fromJson(response);

      showLoadingIndicator.value = false;
      if (responseModel.code == responseSuccess) {
        arrAttendanceReport.clear();
        arrAttendanceReport.assignAll(responseModel.data ?? []);
        processAttendanceReportResponse(responseModel);

        getAttendanceShift();
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> getAttendanceShift() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getActiveAttendanceShift();

      AttendanceShiftResponseModel responseModel =
          AttendanceShiftResponseModel.fromJson(response);

      showLoadingIndicator.value = false;
      if (responseModel.code == responseSuccess) {
        userPreferences.setLedgerID(responseModel.data?.id);
        processAttendanceShiftResponse(responseModel);
        getOverTimeList(responseModel.data?.id);
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> getOverTimeList(String? id) async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getOverTimeList(ledgerID: id);

      OverTimeListResponseModel responseModel =
          OverTimeListResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        String empUserID = await userPreferences.getHRMSUserId();
        await userPreferences.getFaceList();
        update();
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

  Future<void> getLateFineList(String? id) async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getLateFineLists(ledgerID: id);

      LateFineListResponseModel responseModel =
          LateFineListResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {}

      showLoadingIndicator.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> switchCurrentUser({
    required BuildContext context,
    required Roles role,
  }) async {
    try {
      showLoadingIndicator.value = true;

      userPreferences.setUserRoleID(role.id ?? '');
      userPreferences.setUserRole(role.role ?? '');
      userPreferences.setUserName(role.employee?.user?.name ?? '');
      userPreferences.setUserCompanyName(role.company?.popularName ?? '');

      final Map<String, String> data = {
        'role_id': role.id!,
      };

      final dynamic response = await _repository.switchUserRole(
        data: data,
      );

      SwitchUserResponseModel responseModel =
          SwitchUserResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        // userPreferences.processLogout(isFromProfileSwitch: true);

        await cacheUserProperties(responseModel);

        fetchCachedUserProperties();

        userPreferences.getUserDetails().then((value) {
          Get.offAll(() => const StaffDashboardView());
        });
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

  //Todo(Vivek):Needs to make this common function
  Future<void> cacheUserProperties(
    SwitchUserResponseModel responseModel,
  ) async {
    if (responseModel.data?.magnetoTokens != null) {
      TokenStorage.setToken(
          responseModel.data?.magnetoTokens?.accessToken ?? '');
      TokenStorage.setRefreshToken(
          responseModel.data?.magnetoTokens?.refreshToken ?? '');
      userPreferences
          .setUserEmail(responseModel.data?.magnetoTokens?.user?.email ?? '');
      userPreferences
          .setUserName(responseModel.data?.magnetoTokens?.user?.name ?? '');
      userPreferences
          .setUserID(responseModel.data?.magnetoTokens?.user?.userId ?? '');
      userPreferences.setUserProfilePic(
          responseModel.data?.magnetoTokens?.user?.profilePicUrl ?? '');
    }

    if (responseModel.data?.hrTokens != null) {
      TokenStorage.setSmeUserToken(
          responseModel.data?.hrTokens?.accessToken ?? '');
      TokenStorage.setSmeRefreshToken(
          responseModel.data?.hrTokens?.refreshToken ?? '');

      Map<String, dynamic>? decodedToken = JwtUtils()
          .decodedAccessToken(responseModel.data?.hrTokens?.accessToken ?? '');

      if (decodedToken != null) {
        userPreferences.setHRMSCompanyId(decodedToken["company_id"]);
        userPreferences.setHRMSUserId(decodedToken["hrms_user_id"]);
        userPreferences.setHRMSEmpId(decodedToken["employee_id"]);
      } else {
        Utils.showToastMessage(
            message:
                'Token could not be decoded. Token: ${responseModel.data?.hrTokens?.accessToken}');
        return;
      }
    }

    userPreferences.setUserRoleID(responseModel.data?.hrTokens?.roleId ?? '');
    TokenStorage.setTempUserToken('');
  }

  Future<void> fetchCachedUserProperties() async {
    selectedCompanyName.value = await userPreferences.getUserCompanyName();
    selectedRoleName.value =
        Utils().getBusinessRoleSelected(await userPreferences.getUserRole());
    selectedRoleId.value = await userPreferences.getUserRoleID();
    userProfilePic.value = await userPreferences.getUserProfilePic();
    startTimer();
  }

  void processAttendanceShiftResponse(
    AttendanceShiftResponseModel responseModel,
  ) {
    allowClockIn.value = responseModel.meta?.allowClockIn ?? false;
    configMessage.value = responseModel.meta?.message ?? '';
    regularizationAttendance.value =
        responseModel.data?.regularisationAttendance ?? false;
    isOffDay.value = responseModel.data?.isOffDay ?? false;

    if (responseModel.meta!.allowClockIn == false) {
      disableClockIn.value = true;
      return;
    }

    if (responseModel.data == null) {
      // Don't show anything
    } else if (responseModel.data!.isLeave == true ||
        responseModel.data!.isOffDay == true) {
      // Show leave tag
      isOnLeave.value = true;
    } else if (responseModel.meta!.allowClockIn ?? false) {
      showClockOut.value = false;
      // Show Clock In disabled
    } else if (responseModel.data!.numberOfTimesPunched! >= 2 ||
        responseModel.data!.isRegularisationApproved()) {
      showClockCard.value = false;
      showStatusOnly.value = true;
      // Hide clock-in/out button
    } else if (responseModel.data!.numberOfTimesPunched! == 1) {
      showClockOut.value = true;
      // Show Clock Out (red)
    } else if (isEvenAction(responseModel.data!.numberOfTimesPunched)) {
      showClockCard.value = false;
      // Hide clock button
    } else {
      // Default: Show Clock In (green)

      showClockOut.value = false;
    }

    if (responseModel.data?.attendanceLedgerDetail != null) {
      final bool isEvenPunch =
          isEvenAction(responseModel.data!.numberOfTimesPunched ?? 0);
      showRegularizationAttendance =
          responseModel.data?.isRegularisationApproved() ?? false;
//Todo(Vivek) condition to be checked by Ramu sir (showRegularizationAttendance)
      if (isEvenPunch) {
        // textViewClockInEnabled = false;  disable clock in
        // textViewClockInVisible = false;
        // viewClockVisible = false;

        // clockInButtonColor = Colors.yellow; // R.color.yellow_v1 equivalent
        // clockInButtonBackground = null; // No background when disabled

        // disable clock-in with yellow color
        showClockCard.value = false;
        disableClockIn.value = false;
        showStatusOnly.value = true;
      } else {
        // textViewClockInEnabled = true;
        // textViewClockInVisible = true;
        // viewClockVisible = true;
        //
        // clockInText = getRemoteString("button_clock_out");
        // clockInTag = "CLOCK_OUT";
        // clockInButtonColor = Colors.red; // R.color.red_v1
        // clockInButtonBackground = redRoundedCornerBackground; // Your custom decoration

        // show clock-out with red color
        showClockOut.value = true;
      }
    } else {
      showClockOut.value = false;
      // Default: Show Clock In (green)
    }
  }

  void processAttendanceReportResponse(
    attendance_report.AttendanceReportResponseModel responseModel,
  ) {
    List<attendance_report.Data> arrAttendanceReport = responseModel.data ?? [];
    attendance_report.Data arrItem = arrAttendanceReport[0];

    isOnLeave.value = arrItem.isLeave ?? false;
    List<attendance_report.AttendanceLedgerDetail>? ledgerDetail =
        arrItem.attendanceLedgerDetail;
    if (arrAttendanceReport.isNotEmpty) {
      if (ledgerDetail != null && ledgerDetail.isNotEmpty) {
        // Filter for CHECK_IN and CHECK_OUT
        getCheckInOutDetails(ledgerDetail);
      }
      fetchAttendanceID(arrItem);
    }
  }

  void redirectToAttendanceDetailView(String id) {
    if (arrAttendanceReport.isNotEmpty) {
      for (int i = 0; i < arrAttendanceReport.length; i++) {
        if (arrAttendanceReport[i].id == id) {
          selectedItem =
              arrAttendanceReport[i]; // Assign the full object, not just the id

          break;
        }
      }

      if (selectedItem != null) {
        final AttendanceController attendanceController =
            Get.find<AttendanceController>();

        attendanceController.redirectToAttendanceDetail(selectedItem!);
        print(selectedItem);
      }
    }
  }

  void fetchAttendanceID(attendance_report.Data arrItem) {
    String attendanceId = arrItem.id ?? '';

    userPreferences.setTodaysAttendanceID(attendanceId);

    numberOfTimesPunched.value = arrItem.numberOfTimesPunched ?? 0;
  }

  void getCheckInOutDetails(
      List<attendance_report.AttendanceLedgerDetail> ledgerDetail) {
    if (ledgerDetail.isEmpty) return;

    final checkInList = <attendance_report.AttendanceLedgerDetail>[];
    final checkOutList = <attendance_report.AttendanceLedgerDetail>[];

    if (ledgerDetail.length >= 1) {
      checkInList.add(ledgerDetail.first); // first entry = check-in
    }

    if (ledgerDetail.length >= 2) {
      checkOutList.add(ledgerDetail.last); // second entry = check-out
    }

    getCheckInAddress(checkInList);
    getCheckOutAddress(checkOutList);
  }

  void getCheckInAddress(
    List<attendance_report.AttendanceLedgerDetail> checkInList,
  ) {
    if (checkInList.isNotEmpty) {
      var checkIn = checkInList.first;
      if (checkIn.address != null) {
        checkInAddress.value = checkIn.address?.locality ?? '';
        if (checkIn.actionTime != null) {
          checkInActionTime.value = checkIn.actionTime ?? '';
        }
      }
    }
  }

  void getCheckOutAddress(
    List<attendance_report.AttendanceLedgerDetail> checkOutList,
  ) {
    if (checkOutList.isNotEmpty) {
      var checkOut = checkOutList.first;
      if (checkOut.address != null) {
        checkOutAddress.value = checkOut.address?.locality ?? '';
        if (checkOut.actionTime != null) {
          checkOutActionTime.value = checkOut.actionTime ?? '';
        }
      }
    }
  }

  void getUpdatedSelectedRoleIndex() {
    if (selectedRoleId.isNotEmpty) {
      for (int i = 0; i < arrRoleList.length; i++) {
        Roles arrItem = arrRoleList[i];
        if (selectedRoleId.value == arrItem.id) {
          roleSelectedIndex.value = i;
          break;
        }
      }
    }
  }

  void extractAttendanceConfig(StaffBasicDetailsResponseModel responseModel) {
    AttendanceConfig? attendanceConfig = responseModel.data?.attendanceConfig;
    if (attendanceConfig != null) {
      if (attendanceConfig.allowedSelfMarking ?? false) {
        allowSelfAttendance.value = attendanceConfig.allowedSelfMarking!;

        //Check if user has to register selfie
        isPhotoAttendanceConfig.value = attendanceConfig.isPhoto ?? false;
        isLocationAttendanceConfig.value = attendanceConfig.isLatLon ?? false;

        //Photo Enabled
        isFaceRegistered.value = attendanceConfig.isFaceRegistered ?? false;
        if (isPhotoAttendanceConfig.value && !isFaceRegistered.value) {
          showRegisterSelfieMsg.value = true;
        }

        //CRN Details
        isCrnEnabled.value = attendanceConfig.isCrn ?? false;
      }
    }
  }

  void onClockInTap() async {
    if (allowSelfAttendance.value) {
      //   //Todo(Vivek):Uncomment After Complete of My Leave Flow & Implement Add Selfie.
      if (isPhotoAttendanceConfig.value) {
        await setupPhotoAttendanceFlow(isClockOut: false);
      } else if (isLocationAttendanceConfig.value) {
        await setupLocationAttendanceFlow();
      }
    } else {
      Utils.showToastMessage(message: 'Marking Attendance not Enabled');
    }
  }

  void onClockOutTap() async {
    if (!allowSelfAttendance.value) {
      Utils.showToastMessage(message: 'Marking Attendance not Enabled');
      return;
    }
    isClockInStarted.value = true;
    if (isPhotoAttendanceConfig.value) {
      await setupPhotoAttendanceFlow(isClockOut: true); // 👈 wait here
    } else if (isLocationAttendanceConfig.value) {
      await setupLocationAttendanceFlow(); // 👈 run only if photo flow not used
    }
  }

  Future<void> setupPhotoAttendanceFlow({bool isClockOut = false}) async {
    if (userPreferences.showSelfieCard.value) {
      //Todo(Vivek):Needs to Open here Register Selfie msg pop up.
      RegisterSelfieBottomSheet(
        onCancel: () {
          Get.back();
          isClockInStarted.value = false;
        },
        onRegister: () {
          isClockInStarted.value = false;
          Get.off(() => const SelfieRegisterView());
        },
      ).show(Get.context!);
      return;
    } else {
      //open camera
      ProfileController profileController = Get.put(ProfileController());
      await profileController.initializeCamera();
      if (profileController.frontCamera != null) {
        String? imagePath = await Get.to(() => FaceCameraScreen(
              camera: profileController.frontCamera!,
            ));
        if (imagePath != null) {
          if (kDebugMode) {
            print("Image Path ::=>$imagePath");
          }
          uploadSingleSelfie(imagePath);
        }
      } else {
        isClockInStarted.value = false;
        print("Front camera is not available.");
      }
    }
  }

  Future<void> uploadSingleSelfie(String imagePath) async {
    try {
      //Creating File Instance for Path and Name
      showLoadingIndicator.value = true;
      File file = File(imagePath);
      String fileName = file.path.split('/').last;
      Uint8List uint8List = await file.readAsBytes();

      //Creating File Model for Communication via API
      FileModel fileModel = FileModel(
          filePath: imagePath,
          fileName: fileName,
          keyNameToUpload: 'filename',
          fileBytes: uint8List);

      final dynamic response = await _repository.uploadSingleSelfie(fileModel);

      SinglePhotoUploadResponseModel responseModel =
          SinglePhotoUploadResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrSinglePhoto.clear();
        arrSinglePhoto
            .assignAll(responseModel.data != null ? [responseModel.data!] : []);

        print(':::=>Uploaded in single selfie');

        showLoadingIndicator.value = false;
        // isClockInStarted.value = false;
        showClockOut.value = true;
        await setupLocationAttendanceFlow();
      }
    } catch (e, st) {
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> setupLocationAttendanceFlow() async {
    // print('Your attendance has been marked');
    showLoadingIndicator.value = true;
    showClockOut.value = true;
    try {
      String ledgerID = await userPreferences.getLedgerID() ?? '';
      AttendanceRequestBody data = await getUserCurrentLocation();
      final dynamic response = await _repository.markAttendance(
        ledgerID: ledgerID,
        data: data.toJson(),
      );
      showLoadingIndicator.value = false;

      if (response != null) {
        MarkAttendanceResponseModel responseModel =
            MarkAttendanceResponseModel.fromJson(response);
        if (responseModel.code == responseSuccess) {
          await getEmployeeBasicDetails();
          isClockInStarted.value = false;

          if (responseModel.data?.isRestrictedLocationVerified == 2) {
            showRestrictedLocationAlert();
          }
        } else {
          isClockInStarted.value = false;
          Utils.showToastMessage(message: responseModel.message ?? '');
        }
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      isClockInStarted.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<AttendanceRequestBody> getUserCurrentLocation() async {
    Map<String, dynamic> locationData = await Utils().getCurrentLocation();

    double lat = locationData['latitude'];
    double lon = locationData['longitude'];
    String? photoUrl;
    if (arrSinglePhoto.isNotEmpty) {
      photoUrl = arrSinglePhoto.first.url;
    }
    GeoCoordinateRequest geoCoordinate =
        GeoCoordinateRequest(lat: lat, lon: lon);

    AddressRequest address = AddressRequest(
      city: locationData['city'],
      locality: locationData['locality'],
      geoCoordinate: geoCoordinate,
      state: locationData['state'],
      street: locationData['street'],
      zip: locationData['zip'],
    );

    AttendanceRequestBody body = AttendanceRequestBody(
        address: address, lat: lat, lon: lon, photoUrl: photoUrl);

    return body;
  }

  String getTomorrowDate() {
    DateTime tomorrow =
        DateTime.now().add(const Duration(days: 1)); // Get next day's date
    return DateFormat('dd MMM yyyy').format(tomorrow); // Format: "13 Mar 2025"
  }

  bool isEvenAction(noOfTimesPunched) {
    return noOfTimesPunched % 2 == 0;
  }

  Future<void> acceptStaffInvitation(
      {required String employeeId, required bool isAccepted}) async {
    try {
      showLoadingIndicator.value = true;
      String? empId = employeeId;

      var data = {
        "approval_status": isAccepted,
        "login_source": AppConstant.loginSource
      };
      final dynamic response =
          await _repository.acceptStaffInvitation(data, empId);

      AcceptStaffInvitationResponseModel responseModel =
          AcceptStaffInvitationResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        await listPendingUserRole(
          employmentStaus: AppConstant.empStatusPending,
          hrmsRole: AppConstant.hrmsRole,
        );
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

  Future<void> getVernacularDetails() async {
    vernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.appContent,
        languageCode: userPreferences.selectedLocale.value.languageCode);

    if (vernacularHelper != null) {
      final contentMap = await vernacularHelper!.loadModuleContent();
      roleLoading = contentMap[utils.AppConstant.vernacularModuleProfileLoading];
      vernacularBottomMenu= contentMap[utils.AppConstant.vernacularModuleMenuStaff];
      getEmploymentDetails();
    }
  }
  String getBusinessRoleText(String roleName, {bool isLabel = false}) {
    // Map role to Firebase key
    String key;
    switch (roleName) {
      case 'BUSINESS_OWNER':
        key = isLabel ? 'label_business_owner' : 'label_business_owner_desc';
        break;
      case 'BUSINESS_MANAGER':
        key =
            isLabel ? 'label_business_manager' : 'label_business_manager_desc';
        break;
      case 'BUSINESS_STAFF':
        key = isLabel ? 'label_business_staff' : 'label_business_staff_desc';
        break;
      default:
        key = isLabel
            ? 'label_candidate_account'
            : 'label_candidate_account_desc';
    }

    return vernacularHelper?.getValueForKeyFromList(key,
            arrLocalMap: roleLoading) ??
        '';
  }

  Future<void> getEmploymentDetails() async {
    VernacularHelper staffVernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.staffHomecontent,
        languageCode: userPreferences.selectedLocale.value.languageCode);

    if (staffVernacularHelper != null) {
      final contentMap = await staffVernacularHelper!.loadModuleContent();
      final content = contentMap[utils.AppConstant.vernacularModuleHome];
      if (content != null && content is List) {
        vernacularStaffDetails.assignAll(content);
        getLabelMyLeaveTitle();
      }
    }
  }

  String getLabelEmploymentDetails() {
    return vernacularHelper?.getValueForKeyFromList(
            'label_your_employment_details',
            arrLocalMap: vernacularStaffDetails) ??
        '';
  }

  String getLabelCurrentEmployer() {
    return vernacularHelper?.getValueForKeyFromList('label_current_employer',
            arrLocalMap: vernacularStaffDetails) ??
        '';
  }

  String getLabelJoiningDate() {
    return vernacularHelper?.getValueForKeyFromList('label_joining_date',
            arrLocalMap: vernacularStaffDetails) ??
        '';
  }

  String getLabelShiftTiming() {
    return vernacularHelper?.getValueForKeyFromList('text_shift_timing',
            arrLocalMap: vernacularStaffDetails) ??
        '';
  }
  void getLabelMyLeaveTitle(){
    myLeaveTitle.value = vernacularHelper?.getValueForKeyFromList('label_my_leave_title',
        arrLocalMap: vernacularStaffDetails) ??
        '';
  }
  String getMenuHome(int index) {
    try {
      final result = vernacularHelper?.getValueForKeyFromList(
        'array_menu_staff',
        arrLocalMap: vernacularBottomMenu,
      ) ??
          '';

      if (result.isNotEmpty) {
        final menuItems = result.split('|').map((e) => e.trim()).toList();

        if (index >= 0 && index < menuItems.length) {
          return menuItems[index];
        }
      }
      return '';
    } catch (e) {
      print('Exception:: $e');
      return '';
    }
  }


}
