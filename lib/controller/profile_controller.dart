import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:workex_jobs_flutter/components/bottom_sheet_progress_indicator.dart';
import 'package:workex_jobs_flutter/components/permission_grant_button.dart';
import 'package:workex_jobs_flutter/components/register_selfie_bottom_sheet.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/file_upload/file_model.dart';
import 'package:workex_jobs_flutter/model/geo_fencing_location/geo_fencing_location_response_model.dart';
import 'package:workex_jobs_flutter/model/geo_fencing_location/geo_fencing_location_response_model.dart'
    as geo_Fencing_location;
import 'package:workex_jobs_flutter/model/geo_fencing_location/geo_fencing_location_response_model.dart';
import 'package:workex_jobs_flutter/model/geo_fencing_location/geo_fencing_location_response_model.dart'
    as geo_Fencing_location;
import 'package:workex_jobs_flutter/model/upload_selfie/delete_face_response_model.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/register_face_response_model.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/register_face_response_model.dart'
    as register_face;
import 'package:workex_jobs_flutter/model/upload_selfie/single_photo_upload_response_model.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/single_photo_upload_response_model.dart'
    as single_photo;
import 'package:workex_jobs_flutter/pages/selfie_view/selfie_register_view.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/selfie_capture_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/home_view.dart';
import 'package:workex_jobs_flutter/repositry/profile/profile_repository.dart';
import 'package:workex_jobs_flutter/repositry/profile/selfie_repository.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart' as utils;
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:workex_jobs_flutter/utils/vernacular_helper.dart';

class ProfileController extends GetxController {
  RxBool showLoadingIndicator = false.obs;
  var profileImage = Rx<File?>(null); // For CircleAvatar
  var selfieImages = List<Rx<File?>>.generate(3, (_) => Rx<File?>(null))
      .obs; // For Selfie Section
  var isImageVerified =
      List<RxBool>.generate(3, (_) => false.obs).obs; // Verification status
  final ImagePicker picker = ImagePicker();
  var profilePicUrl = ''.obs; // Store the profile pic URL

  RxBool isVerified = false.obs;
  RxBool isPending = false.obs;

  RxList<register_face.Data> arrRegisterFace = <register_face.Data>[].obs;
  register_face.Data? registerFaceList;

  RxList<single_photo.Data> arrSinglePhoto = <single_photo.Data>[].obs;
  single_photo.Data? singlePhoto;

  RxList<geo_Fencing_location.Data> arrGeoFencingLocation =
      <geo_Fencing_location.Data>[].obs;

  var status = Permission.camera.status;

  final SelfieRepository _repository = SelfieRepository();

  RxInt index = 0.obs;
  CameraDescription? frontCamera;
  RxBool showCaptureView = true.obs;
  RxString capturePhotoPath = ''.obs;

  RxBool isClockOutMode = false.obs;

  UserPreferencesController userPreferencesController =
      Get.find<UserPreferencesController>();

  double maxWidth = 250;
  RxDouble position = 0.0.obs;

  var countdown = 0.obs;
  RxBool isCountingDown = false.obs;
  VoidCallback? _onCountdownComplete;
  int _currentCountdown = 0;
  var initialCountdownValue = 3.obs;
  Timer? _timer;
  final RxBool isFaceVisible = false.obs;
  final RxBool isFaceDetectedAndAligned = false.obs;
  final RxBool isSliderHide = false.obs;

  final ProfileRepository _profileRepository = ProfileRepository();
  var geolocationData = Rxn<dynamic>();

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  VernacularHelper? profileVernacularHelper;
  VernacularHelper? currentEmploymentVernacularHelper;
  VernacularHelper? languageChangeVernacularHelper;
  List<dynamic> vernacularProfileDetails = [];
  List<dynamic> vernacularCurrentEmployment = [];
  List<dynamic> vernacularLanguageChange = [];
  RxString profileTitle = ''.obs;
  RxString personalInfoTitle = ''.obs;
  RxString currentEmploymentTitle = ''.obs;
  RxString legalNameTitle = ''.obs;
  RxString hintMonthlySalary = ''.obs;
  RxString joiningDateTitle = ''.obs;
  RxString settingsTitle = ''.obs;
  RxString selfieTitle = ''.obs;
  RxString selfieDesc = ''.obs;
  RxString languageTitle = ''.obs;
  RxString languageDesc = ''.obs;
  RxString titleLogout = ''.obs;
  RxString preferredLanguageTitle = ''.obs;
  RxString totalLanguageTitle = ''.obs;
  RxString setButtonLabel = ''.obs;
  RxString yesButtonLabel = ''.obs;
  RxString noButtonLabel = ''.obs;


  RxList<Map<String, dynamic>> settingsItems = <Map<String, dynamic>>[].obs;
  @override
  void onInit() {
    super.onInit();
    getProfileDetail();
    ever(userPreferencesController.selectedLocale, (Locale locale) {
      getProfileDetail();
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void resetAttendanceState() {
    // Reset flags
    isFaceDetectedAndAligned.value = false;
    isCountingDown.value = false;

    // Reset slider position
    position.value = 0.0;

    // Reset AppConstant slider hide
    isSliderHide.value = false;

    // Reset countdown display value
    countdown.value = initialCountdownValue.value;
  }

  // Observable to hold the geolocation data

  // Pick Image for Selfie Upload (Each Slot)
  Future<void> pickSelfieImage(index) async {
    showLoadingIndicator.value = false;
    try {
      if (index >= 0 && index < selfieImages.length) {
        await initializeCamera();

        showCaptureView.value = true;
        capturePhotoPath.value = '';

        // Navigate to CameraScreen and get the captured image path
        final result =
            await Get.to(() => SelfieCaptureView(currentIndex: index));
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  Future<void> pickSelfieFromGallery(int index) async {
    try {
      if (index >= 0 && index < selfieImages.length) {
        final ImagePicker picker = ImagePicker();

        // Picking the image from the gallery
        final XFile? pickedFile =
            await picker.pickImage(source: ImageSource.gallery);

        if (pickedFile != null) {
          // Call the upload function with the selected image path
          await uploadSingleSelfie(pickedFile.path);
        } else {
          print('No image selected');
        }
      }
    } catch (e) {
      print('Error picking image from gallery: $e');
    }
  }

  Future<void> updateCapturePhoto(String result, int index) async {
    selfieImages[index].value = File(result);
    capturePhotoPath.value = result;

    isImageVerified[index].value = false;
    selfieImages.refresh();

    showCaptureView.value = false;
    print('Image picked successfully: $result');
  }

  void updateCaptureView() {
    Get.back();
    resetAttendanceState();
    showCaptureView.value = true;
    showLoadingIndicator.value = false;
  }

  Future<void> initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      throw Exception('No cameras available on this device.');
    }
    frontCamera = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );
  }

  // Mark Image as Verified
  void verifyImage(int index) {
    if (index >= 0 && index < isImageVerified.length) {
      isImageVerified[index].value = true;
    }
  }

  void openRegisterSelfieBottomSheet(String? id) {
    RegisterSelfieBottomSheet(
      onCancel: () {
        Get.back();
      },
      onRegister: () {
        showLoadingIndicator.value = true;
        userPreferencesController.getFaceList();
        Get.off(() => const SelfieRegisterView());
      },
    ).show(Get.context!);
  }

  void redirectToPermissionManager(int index) async {
    try {
      if (Platform.isAndroid) {
        var status = await Permission.camera.status;

        if (status.isGranted) {
          print('Permission granted. Opening camera...');
          pickSelfieImage(index);
        } else {
          print('Permission denied');
          Get.to(() => PermissionGrantButton());
        }
      } else if (Platform.isIOS) {
        final cameraStatus = await Permission.camera.request();
        final microPhoneStatus = await Permission.microphone.request();

        if (cameraStatus.isGranted && microPhoneStatus.isGranted) {
          pickSelfieImage(index);
        } else {
          if (!cameraStatus.isGranted) {
            checkCameraPermission();
            return;
          }

          checkMicrophonePermission();
          return;
        }
      }
    } catch (e) {
      print('Error checking permissions: $e');
    }
  }

  Future<void> checkMicrophonePermission() async {
    final microPhoneStatus = await Permission.microphone.status;

    if (!microPhoneStatus.isGranted) {
      // Show Alert Dialog
      Get.dialog(
        AlertDialog(
          title: const Text('Permission Required'),
          content: const Text(
              "Microphone permission is required for taking a selfie. Please go to the app settings and enable it."),
          actions: [
            TextButton(
              onPressed: () {
                Get.back(); // Close the dialog
              },
              child: const Text('Ok'),
            ),
          ],
        ),
        barrierDismissible: false,
      );
    }
  }

  Future<void> checkCameraPermission() async {
    final cameraStatus = await Permission.camera.status;

    if (!cameraStatus.isGranted) {
      // Show Alert Dialog
      Get.dialog(
        AlertDialog(
          title: const Text('Permission Required'),
          content: const Text(
              "Camera permission is required for taking a selfie. Please go to the app settings and enable it."),
          actions: [
            TextButton(
              onPressed: () {
                Get.back(); // Close the dialog
              },
              child: const Text('Ok'),
            ),
          ],
        ),
        barrierDismissible: false,
      );
    }
  }

  void requestCameraPermission(context, int index) async {
    final status = await Permission.camera.request();
    if (status.isGranted) {
      print('Camera permission granted. Opening camera...');
      pickSelfieImage(index);
      Get.back();
    } else if (status.isDenied) {
      print('Permission denied by user.');
      Utils.showToastMessage(message: 'Permission denied by user.');
    } else if (status.isPermanentlyDenied) {
      print('Permission permanently denied. Please enable it from settings.');
      openAppSettings();
    }
  }

  Future<void> uploadSingleSelfie(String imagePath) async {
    showLoadingIndicator.value = true;
    try {
      //Creating File Instance for Path and Name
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
        registerFace(responseModel.data!.url);
        showLoadingIndicator.value = false;
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> registerFace(String? url) async {
    showLoadingIndicator.value = true;
    try {
      String empId = await userPreferencesController.getEmployeeId();
      var data = {'face_url': url};
      final dynamic response =
          await _repository.registerFace(empId: empId, data: data);
      RegisterFaceResponseModel responseModel =
          RegisterFaceResponseModel.fromJson(response);
      if (responseModel.code == responseSuccess ||
          responseModel.code == responseSuccess1) {
        arrRegisterFace.clear();
        arrRegisterFace
            .assignAll(responseModel.data != null ? [responseModel.data] : []);
        print('Register Face URL:::=> ${responseModel.data.faceUrl}');
        Get.back();
        userPreferencesController.getFaceList();
        showLoadingIndicator.value = false;
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  void deleteFace(String? id) async {
    try {
      showLoadingIndicator.value = true;
      String empId = await userPreferencesController.getEmployeeId();
      final dynamic response = await _repository.deleteFace(id);
      DeleteFaceResponseModel responseModel =
          DeleteFaceResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        userPreferencesController.getFaceList();
        print('Face deleted successfully');
      } else {
        print('Failed to delete face: ${responseModel.message}');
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

  void redirectToDashboardView() {
    Get.back();
  }

  String photoVerification(int index) {
    if (userPreferencesController.arrFaceList[index].isVerified == true) {
      return 'VERIFIED';
    } else if (userPreferencesController.arrFaceList[index].isRejected ==
        true) {
      return 'REJECTED';
    } else {
      return 'VERIFICATION PENDING';
    }
  }

  Color photoBackgroundColor(int index) {
    if (userPreferencesController.arrFaceList[index].isVerified == true) {
      return kGreenColor;
    } else if (userPreferencesController.arrFaceList[index].isRejected ==
        true) {
      return kWarningColor;
    } else {
      return kOrangeColor;
    }
  }

  String pendingVerificationTitle() {
    if (userPreferencesController.pendingVerificationCount >= 1) {
      return 'Photos under verification';
    } else {
      return 'Register Your Selfie';
    }
  }

  String pendingVerificationSubTitle() {
    if (userPreferencesController.pendingVerificationCount >= 1) {
      return 'You will be notified once its been verified. Till then you wont be able to clock in';
    } else {
      return 'Selfie needs to be added for attendance to work';
    }
  }

  buttonTextVerificationStatus() {
    if (userPreferencesController.pendingVerificationCount >= 1) {
      return 'Pending';
    } else {
      return 'Register Selfie now';
    }
  }

  void openSelfieRegisterView() {
    Get.to(() => const SelfieRegisterView());
  }

  void updatePosition(double delta, double endPoint) {
    position.value = (position.value + delta).clamp(0.0, endPoint);
  }

  void resetSlider() {
    Future.delayed(const Duration(seconds: 1), () {
      position.value = 0.0;
    });
  }

  String headerTitle() {
    if (!isSliderHide.value) {
      return 'Face Attendance Mode';
    } else if (isCountingDown.value && isFaceDetectedAndAligned.value) {
      return 'Face Found\nPlease do not move your face';
    } else if (!isCountingDown.value && !isFaceDetectedAndAligned.value) {
      // New condition when face is missing or misaligned
      isSliderHide.value = true;
      return 'Please position your face into square';
    }
    return 'Face Attendance Mode';
  }

  Color headerTitleBox() {
    if (!isSliderHide.value) {
      return kBlueColor;
    } else if (isCountingDown.value && isFaceDetectedAndAligned.value) {
      return kGreenColor;
    } else if (!isCountingDown.value && !isFaceDetectedAndAligned.value) {
      // New condition when face is missing or misaligned
      return kWarningColor;
    }
    return kBlueColor;
  }

  Future<void> fetchGeolocation() async {
    try {
      showLoadingIndicator.value = true;
      final dynamic response = await _profileRepository.getGeLocation();
      GeoFencingResponseModel responseModel =
          GeoFencingResponseModel.fromJson(response);
      if (responseModel.code == responseSuccess) {
        arrGeoFencingLocation.clear();
        arrGeoFencingLocation.assignAll(responseModel.data ?? []);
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

  String getSelfieVerificationStatus() {
    if (isAllVerified()) {
      return 'approved';
    } else if (isAllSelfieUploaded()) {
      return 'in_verification';
    } else {
      return 'selfie_upload_pending';
    }
  }

  bool isAllSelfieUploaded() {
    for (var item in userPreferencesController.arrFaceList) {
      if (item.faceUrl == null ||
          item.faceUrl!.isEmpty ||
          item.isRejectedStatus()) {
        return false;
      }
    }
    if (userPreferencesController.minimumRegisteredFaceRequired.value !=
        userPreferencesController.arrFaceList.length) {
      return false;
    }
    return true;
  }

  bool isAllVerified() {
    for (var item in userPreferencesController.arrFaceList) {
      if (item.isVerified == null || item.isVerified == false) {
        return false;
      }
    }
    if (userPreferencesController.minimumRegisteredFaceRequired.value !=
        userPreferencesController.arrFaceList.length) {
      return false;
    }
    return true;
  }

  Future<void> getProfileDetail() async {
    profileVernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.staffContent,
        languageCode:
            userPreferencesController.selectedLocale.value.languageCode);

    if (profileVernacularHelper != null) {
      final contentMap = await profileVernacularHelper!.loadModuleContent();
      vernacularProfileDetails =
          contentMap[utils.AppConstant.vernacularModuleStaffProfile];
      getProfileTitle();
      getPersonalInfoTitle();
      getTitleCurrentEmployment();
      getTitleLegalName();
      getCurrentEmployment();
      getHintJoiningDate();
      getTitleSettings();
      getTitleSelfie();
      getSelfieDesc();
      getTitleLanguage();
      getLanguageDesc();
      getTitleLogout();
      getLanguageSelection();
    }
  }
  void getProfileTitle() {
    profileTitle.value = profileVernacularHelper?.getValueForKeyFromList(
        'title_profile',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getPersonalInfoTitle() {
    personalInfoTitle.value = profileVernacularHelper?.getValueForKeyFromList(
        'label_personal_info',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }

  String getHintName(){
    return profileVernacularHelper?.getValueForKeyFromList('hint_name',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  String getHintMobile(){
    return profileVernacularHelper?.getValueForKeyFromList('hint_mobile',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getTitleCurrentEmployment(){
    currentEmploymentTitle.value = profileVernacularHelper?.getValueForKeyFromList('label_current_employment',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getTitleLegalName(){
    legalNameTitle.value = profileVernacularHelper?.getValueForKeyFromList('hint_name_as_employment',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getHintJoiningDate(){
    joiningDateTitle.value = profileVernacularHelper?.getValueForKeyFromList('hint_join_date',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getTitleSettings(){
    settingsTitle.value = profileVernacularHelper?.getValueForKeyFromList('label_settings',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getTitleSelfie(){
    selfieTitle.value = profileVernacularHelper?.getValueForKeyFromList('button_selfie',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getSelfieDesc(){
    selfieDesc.value = profileVernacularHelper?.getValueForKeyFromList('label_selfie_desc',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getTitleLanguage(){
    languageTitle.value = profileVernacularHelper?.getValueForKeyFromList('button_language',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getLanguageDesc(){
    languageDesc.value = profileVernacularHelper?.getValueForKeyFromList('label_language_desc',
        arrLocalMap: vernacularProfileDetails) ??
        '';
  }
  void getTitleLogout(){
    titleLogout.value = profileVernacularHelper?.getValueForKeyFromList('button_logout',
        arrLocalMap: vernacularProfileDetails) ??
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
      final contentMap = await currentEmploymentVernacularHelper!.loadModuleContent();
      vernacularCurrentEmployment =
          contentMap[utils.AppConstant.vernacularModuleCommonData];
      getHintMonthlySalary();
      getLogoutYesButton();
      getLogoutNoButton();
    }
  }
  void getHintMonthlySalary(){
    hintMonthlySalary.value = currentEmploymentVernacularHelper?.getValueForKeyFromList('label_monthly_salary',
        arrLocalMap: vernacularCurrentEmployment) ??
        '';
  }
  void getLogoutYesButton(){
    yesButtonLabel.value = currentEmploymentVernacularHelper?.getValueForKeyFromList('label_yes',
        arrLocalMap: vernacularCurrentEmployment) ??
        '';
  }
  void getLogoutNoButton(){
    noButtonLabel.value = currentEmploymentVernacularHelper?.getValueForKeyFromList('label_no',
        arrLocalMap: vernacularCurrentEmployment) ??
        '';
  }
  Future<void> getLanguageSelection() async {
    languageChangeVernacularHelper = VernacularHelper(
        moduleName: utils.AppConstant.moduleName,
        version: utils.AppConstant.version,
        fileName: utils.AppConstant.quizRewardsContent,
        languageCode:
        userPreferencesController.selectedLocale.value.languageCode);

    if (languageChangeVernacularHelper != null) {
      final contentMap = await languageChangeVernacularHelper!.loadModuleContent();
      vernacularLanguageChange =
      contentMap[utils.AppConstant.vernacularModuleChangeLanguage];
      getPreferredLanguageTitle();
      getTotalLanguageTitle();
      getSetButtonLabel();
    }
  }
  void getPreferredLanguageTitle(){
    preferredLanguageTitle.value = currentEmploymentVernacularHelper?.getValueForKeyFromList('title_choose_language',
        arrLocalMap: vernacularLanguageChange) ??
        '';
  }
  void getTotalLanguageTitle(){
    totalLanguageTitle.value = currentEmploymentVernacularHelper?.getValueForKeyFromList('label_available_in',
        arrLocalMap: vernacularLanguageChange) ??
        '';

  }
  void getSetButtonLabel(){
    setButtonLabel.value = currentEmploymentVernacularHelper?.getValueForKeyFromList('button_set_language',
        arrLocalMap: vernacularLanguageChange) ??
        '';
  }

  ///Remote config using vernacular helper
  void getRemoteConfigProfileData() async {
    final vernacularHelper = VernacularHelper(
      version: 'v1',
      languageCode: 'en',
      configKey: 'profile_config_staff', // for Remote Config
      xmlKeyName: 'profile_config_staff', // XML key name
    );
    try {
      final localizedMap = await vernacularHelper.loadRemoteConfigContent();

      List<Map<String, dynamic>> items = convertMaptoList(localizedMap);

      List<Map<String, dynamic>> filteredItems = filterProfileArray(items);

      settingsItems.assignAll(filteredItems);
      print('Localize Map:$localizedMap');
    } on Exception catch (e) {
      print(e);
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

  List<Map<String, dynamic>> filterProfileArray(
      List<Map<String, dynamic>> items) {
    final filteredItems = items
        .where((item) =>
    item['is_visible'] == true &&
        ['DOCUMENT', 'SELFIE', 'LANGUAGE', 'LOGOUT'].contains(item['key']))
        .toList();
    return filteredItems;
  }

  List<Map<String, dynamic>> convertMaptoList(localizedMap) {
    final List<Map<String, dynamic>> items = (localizedMap is List)
        ? localizedMap.whereType<Map<String, dynamic>>().toList()
        : (localizedMap is Map)
        ? localizedMap.values.whereType<Map<String, dynamic>>().toList()
        : [];
    return items;
  }

  String getTitleFromKey(String key,{bool isDescription =false}) {
    switch (key) {
      case 'DOCUMENT':
       return isDescription ? 'Upload and Manage your documents securely here': 'Document Locker'  ;

      case 'SELFIE':
       return isDescription ? selfieDesc.value:  selfieTitle.value  ;

      case 'LANGUAGE':
        return isDescription ? languageDesc.value :languageTitle.value  ;

      case 'LOGOUT':
        return isDescription ? '' : titleLogout.value  ;

      default:
        return '';
    // Add more cases as needed
    }
  }

}
