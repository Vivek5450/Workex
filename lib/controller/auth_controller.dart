import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/model/auth/send_otp_response_model.dart';
import 'package:workex_jobs_flutter/model/hrms_login/hrms_login_response_model.dart';
import 'package:workex_jobs_flutter/model/last_login_role/last_login_response_model.dart';
import 'package:workex_jobs_flutter/model/remote_config_model.dart';
import 'package:workex_jobs_flutter/model/send_otp.dart';
import 'package:workex_jobs_flutter/model/validate_otp.dart';
import 'package:workex_jobs_flutter/pages/new_staff_request_page_view.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_loading_view/profile_loading_view.dart';
import 'package:workex_jobs_flutter/repositry/auth/auth_repository.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/services/firebase_services.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';
import 'package:workex_jobs_flutter/utils/vernacular_helper.dart';

import '../model/auth/validate_otp_response_model.dart';
import '../pages/auth/otp_view.dart';
import '../services/preference_service.dart';
import '../utils/constant/app_constant.dart' as utils;

class AuthController extends GetxController {
  var showLoadingIndicator = false.obs;
  var firebaseToken = ''.obs;

  final Rx<TextEditingController> mobileNoController =
      TextEditingController().obs;

  final String privacyPolicyUrl = 'https://panel.workex.jobs/policy/';

  final ScrollController scrollController = ScrollController();
  final FocusNode mobileFocusNode = FocusNode();

  final RxString otpCode = ''.obs;
  final RxInt remainingTime = 30.obs;
  final RxBool canResend = false.obs;
  final RxString _fcmToken = ''.obs;
  late Timer _timer;

  String? firebaseAuthError;
  String? firebaseId;
  int firebaseAnonymousLoginFailedAttempts = 0;
  Rx<List<SettingItem>> selectedLanguages = Rx<List<SettingItem>>([]);
  VernacularHelper? vernacularHelper;
  List<dynamic> otpPageLabel = [];
  List<dynamic> otpPageEditLabel = [];
  RxString labelEnterCode = ''.obs;
  RxString labelSentTo = ''.obs;
  RxString labelDidNotGetCode = ''.obs;
  RxString buttonVerify = ''.obs;
  RxString labelEdit = ''.obs;

  void setFirebaseAuthError(String? error) => firebaseAuthError = error;

  void setFirebaseId(String? id) => firebaseId = id;

  final AuthRepository _repository = AuthRepository();
  UserPreferencesController userPreferences =
      Get.find<UserPreferencesController>();

  List<dynamic> loginPageLabel = [];

  RxString welcomeTitle =''.obs;
  RxString hintMobileInput =''.obs;
  RxString countryCode =''.obs;
  RxString loginLabel =''.obs;
  RxString termsPolicyText =''.obs;


  @override
  void onInit() {
    super.onInit();
    startFirebaseLogin(this);

    getLoginPageLabel();


    ever(userPreferences.selectedLocale, (Locale locale) {
      getLoginPageLabel();
    });
  }

  void verifyOTP({
    required BuildContext context,
    required String mobileNo,
  }) async {
    if (otpCode.value.length == 6) {
      String? deviceID = await Utils().getDeviceId();
      String? firebaseID = await Utils().getFirebaseInstallationId();
      _fcmToken.value = await PreferenceService().getFirebaseIDToken();

      await validateOtp(
        mobileNo: mobileNo,
        context: context,
        request: OtpRequest(
          mobileNo: mobileNo,
          otp: otpCode.value,
          idToken: _fcmToken.value,
          deviceId: deviceID ?? '668cb9e1564b1bec',
          firebaseId:
              firebaseID ?? '1:678377769810:android:5165d26f8b43f2a6d2c88b',
          loginSource: 'MOBILE_ANDROID',
          userAcquisition: UserAcquisition(
            appVersion: AppConstant.appVersion,
            platform: AppConstant.appVersion,
            utm: UTM(
              medium: 'organic',
              source: 'google-play',
              src: 'google-play',
            ),
          ),
        ),
      );
    } else {
      Get.snackbar('Error', 'Please enter a valid 6-digit OTP');
    }
  }

  void validateInput(BuildContext context) {
    final String phone = mobileNoController.value.text;
    if (phone.isEmpty) {
      Utils().showSnackBar(
          context: context, message: 'Mobile number cannot be empty.');
      return;
    } else if (phone.length < 10) {
      Utils().showSnackBar(
          context: context, message: 'Please enter validate mobile number.');
      return;
    }

    sendOtp(context: context);
  }

  void initOTPView() {
    retrieveToken();
    _startTimer();
  }

  void _startTimer() {
    remainingTime.value = 30;
    canResend.value = false;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.value == 0) {
        timer.cancel();
        canResend.value = true;
      } else {
        remainingTime.value--;
      }
    });
  }

  Future<void> retrieveToken() async {
    final String firebaseIDToken =
        await PreferenceService().getFirebaseIDToken();
    String? token = await PreferenceService().getFirebaseToken();
    _fcmToken.value = token ?? '';
    if (kDebugMode) {
      print("Retrieved Firebase Token: $token");
    }
  }

  void disposeTime() {
    _timer.cancel();
  }

  //Firebase methods

  //API
  Future<void> sendOtp({
    required BuildContext context,
  }) async {
    showLoadingIndicator.value = true;
    final String mobileNo = mobileNoController.value.text;
    final String firebaseIDToken =
        await PreferenceService().getFirebaseIDToken();

    try {
      var request = SendOtpRequest(
        mobileNo: mobileNo,
        firebaseToken: firebaseIDToken,
        role: 'EMPLOYEE',
      );

      final dynamic response = await _repository.sendOTP(request.toJson());
      SendOtpResponseModel responseModel =
          SendOtpResponseModel.fromJson(response);

      showLoadingIndicator.value = false;
      if (responseModel.code == responseSuccess) {
        Get.off(() => OtpView(mobileNumber: request.mobileNo));
      } else {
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

  Future<void> validateOtp({
    required OtpRequest request,
    required String mobileNo,
    required BuildContext context,
  }) async {
    try {
      showLoadingIndicator.value = true;

      String? deviceID = await Utils().getDeviceId();
      String? firebaseID = await Utils().getFirebaseInstallationId();
      final String validationsID =
          await PreferenceService().getFirebaseIDToken();

      var request = OtpRequest(
        mobileNo: mobileNo,
        otp: otpCode.value,
        idToken: validationsID,
        deviceId: deviceID ?? '668cb9e1564b1bec',
        firebaseId:
            firebaseID ?? '1:678377769810:android:5165d26f8b43f2a6d2c88b',
        loginSource: 'MOBILE_ANDROID',
        userAcquisition: UserAcquisition(
          appVersion: AppConstant.appVersion,
          platform: AppConstant.appDevice,
          utm: UTM(
            medium: 'organic',
            source: 'google-play',
            src: 'google-play',
          ),
        ),
      );
      final dynamic response = await _repository.validateOTP(request.toJson());

      ValidateOtpResponseModel responseModel =
          ValidateOtpResponseModel.fromJson(response);

      showLoadingIndicator.value = false;

      if (responseModel.code == responseSuccess) {
        userPreferences.setMobileNo(mobileNo);
        TokenStorage.setTempUserToken(responseModel.data?.token ?? '');

        if (responseModel.data?.isNew ?? false) {
          //Todo(RP):Needs to ask Role Selection view
          //intent = new Intent(LoginActivity.this, RoleSelectionActivity.class);
        } else {
          //Profile Loading activity
          Get
            ..delete<AuthController>()
            ..off(() => const ProfileLoadingView());

          //getLastLoginRole();
          //
        }
      } else {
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

  void resendOtp({
    required BuildContext context,
    required String mobileNo,
  }) async {
    canResend.value = false;
    remainingTime.value = 30;

    await sendOtp(
      context: context,
    );

    _startTimer();
  }

  Future<void> getLastLoginRole() async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await _repository.getLastLoginRole();

      LastLoginResponseModel responseModel =
          LastLoginResponseModel.fromJson(response);

      showLoadingIndicator.value = false;

      if (responseModel.code == responseSuccess &&
          responseModel.data?.latestSession != null) {
        //Todo(Vivek):Needs to check role at later stage when manager flow
        userPreferences
            .setUserRoleID(responseModel.data?.latestSession?.role?.id ?? '');

        userPreferences
            .setUserRole(responseModel.data?.latestSession?.role?.role ?? '');

        userPreferences.setUserName(
            responseModel.data?.latestSession?.role?.user?.name ?? '');

        userPreferences.setUserCompanyName(
            responseModel.data?.latestSession?.role?.company?.popularName ??
                '');

        hrmsLogin();
      } else {
        Get.off(() => const NewStaffRequestPageView());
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
      String roleID = await userPreferences.getUserRoleID();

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

        Get
          ..delete<AuthController>()
          ..off(() => const ProfileLoadingView());

        // Get.to(() => const StaffDashboardView());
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

  //Todo(Vivek):Needs to make this common function it is used in Dashboard
  Future<void> cacheUserProperties(
    HrmsLoginResponseModel responseModel,
  ) async {
    if (responseModel.data?.magnetoTokens != null) {
      userPreferences
          .setMarketPalaceUserProperties(responseModel.data!.magnetoTokens!);
    }

    if (responseModel.data?.hrTokens != null) {
      userPreferences.setHrmsUserProperties(responseModel.data!.hrTokens!);
    }

    userPreferences.setUserRoleID(responseModel.data?.hrTokens?.roleId ?? '');
    TokenStorage.setTempUserToken('');
  }


  Future<void> getLoginPageLabel() async {
    vernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.appContent,
        languageCode: userPreferences.selectedLocale.value.languageCode);

    if (vernacularHelper != null) {
      final contentMap = await vernacularHelper!.loadModuleContent();
      loginPageLabel = contentMap[utils.AppConstant.vernacularModuleOnBoarding];
      getWelcomeTitle();
      getHintMobileInput();
      getCountryCode();
      getLoginLabel();
      getTermsPolicy();

      getOtpPageLabel();

    }
  }
  void getWelcomeTitle() {
    welcomeTitle.value = vernacularHelper?.getValueForKeyFromList(
        'label_login_title',
        arrLocalMap: loginPageLabel) ??
        '';
  }
  void getHintMobileInput() {
    hintMobileInput.value = vernacularHelper?.getValueForKeyFromList(
        'hint_mobile_number',
        arrLocalMap: loginPageLabel) ??
        '';
  }
  void getCountryCode() {
    countryCode.value = vernacularHelper?.getValueForKeyFromList(
        'label_plus_91',
        arrLocalMap: loginPageLabel) ??
        '';
  }
  void getLoginLabel() {
    loginLabel.value = vernacularHelper?.getValueForKeyFromList(
        'label_login',
        arrLocalMap: loginPageLabel) ??
        '';
  }


  //Todo :: on tap is left with blue color for privacy policy
  void getTermsPolicy() {
    termsPolicyText.value = vernacularHelper?.getValueForKeyFromList(
        'label_terms',
        arrLocalMap: loginPageLabel) ??
        '';
    print('getTermsPolicy :::: $termsPolicyText');
  }


  Future<void> getOtpPageLabel() async {
    VernacularHelper vernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.appContent,
        languageCode: userPreferences.selectedLocale.value.languageCode);

    if (vernacularHelper != null) {
      final contentMap = await vernacularHelper!.loadModuleContent();
      otpPageLabel = contentMap[utils.AppConstant.vernacularModuleOnBoarding];
      otpPageEditLabel =
          contentMap[utils.AppConstant.vernacularModuleCommonData];
      getLabelEnterCode();
      getLabelSentTo();
      getLabelDidNotGetCode();
      getButtonVerify();
      getLabelEdit();
    }
  }

  void getLabelEnterCode() {
    labelEnterCode.value = vernacularHelper?.getValueForKeyFromList(
            'label_enter_code',
            arrLocalMap: otpPageLabel) ??
        '';
  }

  void getLabelSentTo() {
    labelSentTo.value = vernacularHelper?.getValueForKeyFromList(
            'label_sent_to',
            arrLocalMap: otpPageLabel) ??
        '';
    print('label_sent_to $labelSentTo');
  }

  String formattedLabelSentTo(String mobileNumber) {
    final template = labelSentTo.value;

    // If the template contains the placeholder %1$s, replace it
    if (template.contains('%1\$s')) {
      return template.replaceAll('%1\$s', mobileNumber);
    }

    // Fallback if %1$s not found in string
    return '$template $mobileNumber';
  }

  void getLabelDidNotGetCode() {
    labelDidNotGetCode.value = vernacularHelper?.getValueForKeyFromList(
            'label_did_not_get_code',
            arrLocalMap: otpPageLabel) ??
        '';
  }

  void getButtonVerify() {
    buttonVerify.value = vernacularHelper?.getValueForKeyFromList(
            'button_verify',
            arrLocalMap: otpPageLabel) ??
        '';
  }

  void getLabelEdit() {
    labelEdit.value = vernacularHelper?.getValueForKeyFromList('label_edit',
            arrLocalMap: otpPageEditLabel) ??
        '';
  }
}
