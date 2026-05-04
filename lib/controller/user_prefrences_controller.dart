import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/controller/check_user_role_staff_controller.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/document_locker_controller.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/controller/my_shift_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/controller/resignation_controller.dart';
import 'package:workex_jobs_flutter/controller/salary_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/model/add_fcm/add_fcm_response_model.dart';
import 'package:workex_jobs_flutter/model/face_list/face_list_response_model.dart'
    as face_list;
import 'package:workex_jobs_flutter/model/face_list/face_list_response_model.dart';
import 'package:workex_jobs_flutter/model/hrms_login/hrms_login_response_model.dart';
import 'package:workex_jobs_flutter/model/last_login_role/last_login_response_model.dart';
import 'package:workex_jobs_flutter/model/profile/edit_profile/edit_profile_response_model.dart';
import 'package:workex_jobs_flutter/model/staff_invitation/accept_staff_invitation_response_model.dart';
import 'package:workex_jobs_flutter/pages/auth/language_selector.dart';
import 'package:workex_jobs_flutter/pages/auth/login.dart';
import 'package:workex_jobs_flutter/pages/new_staff_request_page_view.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_loading_view/profile_loading_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/staff_dashboard_view.dart';
import 'package:workex_jobs_flutter/repositry/auth/auth_repository.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/services/firebase_services.dart';
import 'package:workex_jobs_flutter/utils/jwt_utils.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';
import 'package:workex_jobs_flutter/utils/vernacular_helper.dart';

import '../utils/constant/app_constant.dart' as utils;

enum Role {
  employer("EMPLOYER"),
  employee("EMPLOYEE"),
  staff("STAFF"),
  businessOwner("BUSINESS_OWNER"),
  businessStaff("BUSINESS_STAFF"),
  candidate("CANDIDATE"),
  businessManager("BUSINESS_MANAGER");

  final String role;

  const Role(this.role);

  String getRole() => role;
}

class UserPreferencesController extends GetxController {
  static const String _keyUserID = "user_id";
  static const String _keyUserProfilePic = "user_profile_pic";
  static const String _keyUserRoleID = "user_role_id";
  static const String _keyUserRole = "user_role";
  static const String _keyUserName = "user_name";
  static const String _keyUserCompanyName = "user_company_name";
  static const String _keyUserEmail = "user_email";
  static const String _keyUserGender = "user_gender";
  static const String _keyUserDesignation = "user_designation";
  static const String _keyHrmsUserID = "hrms_user_id";
  static const String _keyHrmsCompanyID = "hrms_company_id";
  static const String _keyHrmsEMPID = "hrms_emp_id";
  static const String _keyMobileNo = "mobile_no";
  static const String _keyLedgerID = "ledger_id";
  static const String _keyTodayAttendanceID = "attendance_id";
  static const String _keyHasUploadedDocuments = "has_uploaded_documents";
  static const String _keyEmployeeId = "emp_id";
  static const String _keyLanguage = "local_language";

  RxString userProfilePic = ''.obs;
  RxString userName = ''.obs;
  RxString companyName = ''.obs;
  RxString userRole = ''.obs;
  RxString userMobileNumber = ''.obs;
  RxString userEmailId = ''.obs;
  RxString userGender = ''.obs;
  RxString userDesignation = ''.obs;
  RxBool isLoading = true.obs;
  RxList<face_list.Data> arrFaceList = <face_list.Data>[].obs;
  face_list.Data? faceList;

  RxInt minimumRegisteredFaceRequired = 0.obs;
  RxInt totalCount = 0.obs;
  RxInt verifiedCount = 0.obs;
  RxInt pendingVerificationCount = 0.obs;
  RxInt rejectedCount = 0.obs;
  RxBool showSelfieCard = false.obs;
  var selectedBottomTabIndex = 0.obs;

  RxString version = ''.obs;

  final AuthRepository _repository = AuthRepository();
  RxBool showLoadingIndicator = false.obs;

  late TextEditingController nameController = TextEditingController();
  late TextEditingController mobileController = TextEditingController();
  late TextEditingController emailController = TextEditingController();
  late TextEditingController designationController = TextEditingController();
  late TextEditingController genderController = TextEditingController();

  Timer? getFaceListTimer;

  var isSelected = ''.obs;
  var selectedLocale = const Locale('en').obs;

  final RxString tempSelectedLanguage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getUserDetails();
    loadVersion();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    getFaceListTimer?.cancel();
    super.onClose();
  }

  void loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    version.value = 'App Version ${info.version}+${info.buildNumber}';
  }

  void changeTab(int index) {
    selectedBottomTabIndex.value = index;
  }

  Future<void> setUserID(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserID, value);
  }

  Future<String> getUserID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserID) ?? '';
  }

  Future<void> setHRMSUserId(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyHrmsUserID, value);
  }

  Future<String> getHRMSUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyHrmsUserID) ?? '';
  }

  Future<void> setHRMSEmpId(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyHrmsEMPID, value);
  }

  Future<String> getHRMSEmpId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyHrmsEMPID) ?? '';
  }

  Future<void> setHRMSCompanyId(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyHrmsCompanyID, value);
  }

  Future<String> getHRMSCompanyId(String value) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyHrmsCompanyID) ?? '';
  }

  Future<void> setUserRoleID(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserRoleID, value);
  }

  Future<String> getUserRoleID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserRoleID) ?? '';
  }

  Future<void> setUserRole(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserRole, value);
  }

  Future<String> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserRole) ?? '';
  }

  Future<void> setUserName(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, value);
  }

  Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName) ?? '';
  }

  Future<void> setUserEmail(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserEmail, value);
  }

  Future<String> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail) ?? '';
  }

  Future<void> setUserGender(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserGender, value);
  }

  Future<String> getUserGender() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserGender) ?? '';
  }

  Future<void> setUserDesignation(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserDesignation, value);
  }

  Future<String> getUserDesignation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserDesignation) ?? '';
  }

  Future<void> setUserCompanyName(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserCompanyName, value);
  }

  Future<String> getUserCompanyName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserCompanyName) ?? '';
  }

  Future<void> setUserProfilePic(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserProfilePic, value);
  }

  Future<String> getUserProfilePic() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserProfilePic) ?? '';
  }

  Future<void> setMobileNo(String mobileNo) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyMobileNo, mobileNo);
  }

  Future<String> getMobileNo() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyMobileNo) ?? '';
  }

  Future<void> setLedgerID(String? value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLedgerID, value ?? '');
  }

  Future<String> getLedgerID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLedgerID) ?? '';
  }

  Future<void> setTodaysAttendanceID(String? value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTodayAttendanceID, value ?? '');
  }

  Future<String> getTodaysAttendanceID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyTodayAttendanceID) ?? '';
  }

  Future<void> setHasUploadedDocument(bool? hasUploadedDocuments) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(
        _keyHasUploadedDocuments, hasUploadedDocuments ?? false);
  }

  Future<String> getEmployeeId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyEmployeeId) ?? '';
  }

  Future<void> setEmployeeId(String? value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEmployeeId, value ?? '');
  }

  Future<bool> getHasUploadedDocument(bool? hasUploadedDocuments) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyHasUploadedDocuments) ?? false;
  }

  Future<void> setLocalLanguage(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguage, value);
  }

  Future<String> getLocalLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLanguage) ?? '';
  }

  Future<void> clearStorage() async {
    final prefs = await SharedPreferences.getInstance();

    // Save the language code first
    final languageCode = prefs.getString(_keyLanguage) ?? '';

    // Clear everything
    await prefs.clear();

    // Restore the language code
    if (languageCode.isNotEmpty) {
      await prefs.setString(_keyLanguage, languageCode);
    }
  }

  Future<bool> lookUpGoogle() async {
    try {
      final List<InternetAddress> result =
          await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } on SocketException catch (_) {
      return false;
    }
  }

  Future<void> doLogout() async {
    if (Platform.isAndroid) {
      try {
        showLoadingIndicator.value = true;

        String? fcmToken = await getFirebaseToken();

        final dynamic data = <String, dynamic>{
          'token': fcmToken,
        };

        final dynamic response = await _repository.logout(data);

        HrmsLoginResponseModel responseModel =
            HrmsLoginResponseModel.fromJson(response);

        if (responseModel.code == responseSuccess) {
          processLogout();
        } else {
          Utils.showToastMessage(message: responseModel.message ?? '');
        }
      } catch (e, st) {
        NetworkUtils().showAPIErrorMessage(
          error: e.toString(),
          showErrorMsg: true,
        );
      }
    } else {
      processLogout();
    }
  }

  void processLogout({bool isFromProfileSwitch = false}) async {
    userName.value = '';
    companyName.value = '';
    userRole.value = '';
    clearStorage();
    getFaceListTimer?.cancel();
    Get
      ..delete<AttendanceController>()
      ..delete<DashboardController>()
      ..delete<DocumentLockerController>()
      ..delete<LeaveController>()
      ..delete<ProfileController>()
      ..delete<SalaryController>()
      ..delete<MyShiftController>()
      ..delete<CheckUserRoleStaffController>()
      ..delete<ResignationController>();

    selectedBottomTabIndex.value = 0;
    if (isFromProfileSwitch) {
    } else {
      Get.offAll(() => const LoginView());
    }
  }

  void startPolling() {
    if (getFaceListTimer != null && getFaceListTimer!.isActive) {
      getFaceListTimer!.cancel();
    }
    getFaceList();
    getFaceListTimer = Timer.periodic(
      const Duration(seconds: utils.AppConstant.faceListTimer),
      (_) {
        getFaceList();
      },
    );
  }

  Future<void> checkUserAlreadyLoggedIn() async {
    Future.delayed(const Duration(seconds: 3), () async {
      await requestCameraAndMicrophonePermissions();

      String tempSelectLanguage = await getLocalLanguage();
      print(
          'Local Language On checkUserAlreadyLoggedIn:: ${tempSelectLanguage}');

      if (tempSelectLanguage.isEmpty) {
        Get.to(() => const LanguageSelector(
              isFromSplash: true,
            ));
        return;
      }
      bool userLoggedIn = await isLoggedIn();
      if (userLoggedIn) {
        Get.to(() => const StaffDashboardView());
      } else {
        String tempUserToken = await TokenStorage().getTempUserToken();
        if (tempUserToken.isNotEmpty) {
          Get.off(() => const ProfileLoadingView());
        } else {
          Get.offAll(() => const LoginView());
        }
      }
    });
  }

  Future<void> requestCameraAndMicrophonePermissions() async {
    // Request camera permission
    PermissionStatus result = await Permission.camera.request();
    PermissionStatus microPhone = await Permission.microphone.request();

    print('Camera Permission ${result}');
    print('MicroPhone Permission ${microPhone}');

    //Request location permission
    PermissionStatus resultLocation = await Permission.location.request();
    print('Camera Location ${resultLocation}');
  }

  Future<bool> isLoggedIn() async {
    String userID = await getUserID();
    String hrmsUserID = await getHRMSUserId();

    String token = await TokenStorage().getToken() ?? '';
    String smeUserToken = await TokenStorage().getSmeUserToken() ?? '';

    return (userID.isNotEmpty && token.isNotEmpty) ||
        (hrmsUserID.isNotEmpty && smeUserToken.isNotEmpty);
  }

  void setMarketPalaceUserProperties(MagnetoTokens magnetoTokens) {
    TokenStorage.setToken(magnetoTokens.accessToken ?? '');
    TokenStorage.setRefreshToken(magnetoTokens.refreshToken ?? '');
    setUserEmail(magnetoTokens.user?.email ?? '');
    setUserName(magnetoTokens.user?.name ?? '');
    setUserID(magnetoTokens.user?.userId ?? '');
    setUserProfilePic(magnetoTokens.user?.profilePicUrl ?? '');
  }

  void setHrmsUserProperties(HrTokens hrTokens) {
    TokenStorage.setSmeUserToken(hrTokens.accessToken ?? '');
    TokenStorage.setSmeRefreshToken(hrTokens.refreshToken ?? '');

    Map<String, dynamic>? decodedToken =
        JwtUtils().decodedAccessToken(hrTokens.accessToken ?? '');

    if (decodedToken != null) {
      setHRMSCompanyId(decodedToken["company_id"]);
      setHRMSUserId(decodedToken["hrms_user_id"]);
      setHRMSEmpId(decodedToken["employee_id"]);
    } else {
      Utils.showToastMessage(
          message:
              'Token could not be decoded. Token: ${hrTokens.accessToken}');
      return;
    }
  }

  Future<void> addFCM() async {
    if (Platform.isAndroid) {
      try {
        showLoadingIndicator.value = true;

        String? appInstanceId = await Utils().getFirebaseInstallationId();
        String deviceModel = await Utils().getDeviceModel();
        String? fcmToken = await getFirebaseToken();
        String mobileNo = await getMobileNo();
        String selectedUserRole = await getUserRole();

        final dynamic data = <String, dynamic>{
          'app_instance_id': appInstanceId,
          'device_info': deviceModel,
          'type_of_device': AppConstant.appSource,
          'mobile_no': mobileNo,
          'roles': Utils().getUserRole(selectedUserRole),
          'token': fcmToken,
        };

        final dynamic response = await _repository.addFCMToken(data);
        AddFCMResponseModel responseModel =
            AddFCMResponseModel.fromJson(response);

        if (responseModel.code == responseSuccess) {
          Get.to(() => const StaffDashboardView());
        } else {
          showLoadingIndicator.value = false;
          Utils.showToastMessage(message: responseModel.message ?? '');
        }
      } on Exception catch (e) {
        // TODO
      }
    } else {
      final DashboardController controller = Get.put(DashboardController());
      Get.off(() => const StaffDashboardView());
    }
  }

  Future<void> getUserDetails() async {
    userProfilePic.value = await getUserProfilePic();
    userName.value = await getUserName();
    companyName.value = await getUserCompanyName();
    userRole.value = await getUserRole();
    userMobileNumber.value = await getMobileNo();
    userEmailId.value = await getUserEmail();
    userGender.value = await getUserGender();
    userDesignation.value = await getUserDesignation();
  }

  void onDashboardPageChange({required int index}) {
    selectedBottomTabIndex.value = index;
    if (index == 0) {
      getFaceList();
      // setAppBarTitle('');
    } else if (index == 1) {
      Get.put(AttendanceController()).onInit();
      //setAppBarTitle('My Account');
      // } else if (index == 2) {
      //   //setAppBarTitle('Home');
      //   //Get.find<HomeViewModel>().onLoad();
      // } else if (index == 3) {
      //setAppBarTitle('My Surveys');
      //Get.find<MySurveysViewModel>().onLoad();
      // } else if (index == 4) {
      //setAppBarTitle('My Sessions');
      //Get.find<MySessionViewModel>().onLoad();
    }
  }

  Future<void> getFaceList() async {
    try {
      showLoadingIndicator.value = true;
      final String employeeId = await getEmployeeId();
      final dynamic response =
          await _repository.getFaceLists(empId: employeeId);

      FaceListResponseModel responseModel =
          FaceListResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrFaceList.clear();
        arrFaceList.assignAll(responseModel.data ?? []);

        minimumRegisteredFaceRequired.value =
            responseModel.meta!.minimumRegisteredFaceRequired ?? 0;
        totalCount.value = responseModel.meta!.totalCount ?? 0;
        verifiedCount.value = responseModel.meta!.verifiedCount ?? 0;
        pendingVerificationCount.value =
            responseModel.meta!.pendingVerification ?? 0;
        rejectedCount.value = responseModel.meta!.rejectedCount ?? 0;

        if (isAllVerified()) {
          showSelfieCard.value = false;
        } else if (isAllSelfieUploaded()) {
          showSelfieCard.value = true;
        } else {
          showSelfieCard.value = true;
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

  bool isAllSelfieUploaded() {
    for (var item in arrFaceList) {
      if (item.faceUrl == null ||
          item.faceUrl!.isEmpty ||
          item.isRejectedStatus()) {
        return false;
      }
    }
    if (minimumRegisteredFaceRequired.value != arrFaceList.length) {
      return false;
    }
    return true;
  }

  bool isAllVerified() {
    for (var item in arrFaceList) {
      if (item.isVerified == null || item.isVerified == false) {
        return false;
      }
    }
    if (minimumRegisteredFaceRequired.value != arrFaceList.length) {
      return false;
    }
    return true;
  }

  Future<void> editProfileData() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic data = {
        "name": nameController.text,
        "email": emailController.text,
        "designation": designationController.text,
        "gender": genderController.text,
      };

      final dynamic response = await _repository.editProfileData(data);

      EditProfileResponseModel responseModel =
          EditProfileResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        Get.back();
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> getLastLoginRole() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getLastLoginRole();

      LastLoginResponseModel responseModel =
          LastLoginResponseModel.fromJson(response);

      showLoadingIndicator.value = false;

      if (responseModel.code == responseSuccess && responseModel.data != null) {
        //Todo(Vivek):Needs to check role at later stage when manager flow

        if (responseModel.data!.getUserRole().isNotEmpty) {
          setUserRoleID(responseModel.data?.latestSession?.role?.id ?? '');

          setUserRole(responseModel.data?.latestSession?.role?.role ?? '');

          setUserName(
              responseModel.data?.latestSession?.role?.user?.name ?? '');

          setUserCompanyName(
              responseModel.data?.latestSession?.role?.company?.popularName ??
                  '');

          hrmsLogin();
        } else {
          Get.to(() => const NewStaffRequestPageView());
        }
      } else {
        Get.to(() => const NewStaffRequestPageView());
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> hrmsLogin() async {
    try {
      showLoadingIndicator.value = true;

      String deviceID = await Utils().getDeviceId() ?? '';
      String roleID = await getUserRoleID();

      final dynamic data = <String, dynamic>{
        'device_id': deviceID,
        'login_source': AppConstant.loginSource,
        'role_id': roleID,
      };

      final dynamic response = await _repository.hrmsLogin(data);

      HrmsLoginResponseModel responseModel =
          HrmsLoginResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        await cacheUserProperties(responseModel);
        showLoadingIndicator.value = false;

        redirectToDashboardView();

        // Get.to(() => const StaffDashboardView());
      } else if (responseModel.code == responseError &&
          responseModel.errorType == 'UNPROCESSABLE_ENTITY') {
        // Utils.showToastMessage(message:' The current account details do not belong to a valid staff account.');
        Get.offAll(() => const LoginView());
        Utils.showInvalidStaffAccountDialog();
      } else {
        showLoadingIndicator.value = false;
        Utils.showToastMessage(message: responseModel.message ?? '');
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  void redirectToDashboardView() {
    getUserDetails().then(
      (value) {
        addFCM();
      },
    );
  }

  Future<void> cacheUserProperties(
    HrmsLoginResponseModel responseModel,
  ) async {
    if (responseModel.data?.magnetoTokens != null) {
      setMarketPalaceUserProperties(responseModel.data!.magnetoTokens!);
    }

    if (responseModel.data?.hrTokens != null) {
      setHrmsUserProperties(responseModel.data!.hrTokens!);
    }

    setUserRoleID(responseModel.data?.hrTokens?.roleId ?? '');
    TokenStorage.setTempUserToken('');
  }

  Future<void> cacheUserPropertiesFromRole(
    AcceptStaffInvitationResponseModel responseModel,
  ) async {
    if (responseModel.data?.tokens?.magnetoTokens != null) {
      setMarketPalaceUserProperties(responseModel.data!.tokens!.magnetoTokens!);
    }

    if (responseModel.data?.tokens?.hrTokens != null) {
      setHrmsUserProperties(responseModel.data!.tokens!.hrTokens!);
    }

    setUserRoleID(responseModel.data?.tokens?.hrTokens?.roleId ?? '');
    TokenStorage.setTempUserToken('');
  }

  void languageSelection(String language) {
    isSelected.value = language;
  }

  Future<void> selectLanguage(String language) async {
    isSelected.value = language;
    switch (language) {
      case 'English':
        selectedLocale.value = const Locale('en');
        break;
      case 'हिन्दी':
        selectedLocale.value = const Locale('hi');
        break;
      // Add more as needed
    }
    await setLocalLanguage(selectedLocale.value.toString());
    Get.updateLocale(selectedLocale.value); // Refresh GetMaterialApp
  }

  Future<Map<String, dynamic>> getRemoteConfigEditProfileData() async {
    final vernacularHelper = VernacularHelper(
      version: 'v1',
      languageCode: 'en',
      configKey: 'user_profile_config',
      xmlKeyName: 'user_profile_config',
    );
    final localizedMap = await vernacularHelper.loadRemoteConfigContent();
    print('Localized user Map: $localizedMap');

    if (localizedMap is Map<String, dynamic>) {
      return localizedMap;
    } else {
      return {};
    }
  }

  Future<List<Map<String, dynamic>>> getRemoteConfigLanguageData() async {
    final vernacularHelper = VernacularHelper(
      version: 'v1',
      languageCode: 'en',
      configKey: 'app_languages', // for Remote Config
      xmlKeyName: 'app_languages', // XML key name
    );
    final localizedMap = await vernacularHelper.loadRemoteConfigContent();

    print('Localize Language Map:$localizedMap');
    if (localizedMap is List) {
      return localizedMap.cast<Map<String, dynamic>>();
    } else {
      // handle error or fallback
      return [];
    }
  }
}
