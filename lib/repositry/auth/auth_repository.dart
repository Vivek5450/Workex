import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class AuthRepository {
  Future<dynamic> sendOTP(dynamic data) async {
    ApiManager apiService = await ApiManager.apiV2Instance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.sendOTPURL,
      data: data,
    );
    return response;
  }

  Future<dynamic> validateOTP(dynamic data) async {
    ApiManager apiService = await ApiManager.apiV2Instance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.validateOTPURL,
      data: data,
    );
    return response;
  }

  Future<dynamic> getLastLoginRole() async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI(AppUrl.getLastLoginRole);
    return response;
  }

  Future<dynamic> hrmsLogin(dynamic data) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.postAPI(
      url: AppUrl.hrmsLogin,
      data: data,
    );
    return response;
  }

  Future<dynamic> addFCMToken(dynamic data) async {
    ApiManager apiService = await ApiManager.apiV2Instance;
    final dynamic response = await apiService.postAPI(
      url: AppUrl.addFCM,
      data: data,
    );
    return response;
  }

  Future<dynamic> logout(dynamic data) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.postAPI(
      url: AppUrl.logout,
      data: data,
    );
    return response;
  }
  Future<dynamic> getFaceLists({
    required String? empId,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      '${AppUrl.getFaceLists}?employee_id=$empId',
    );
    return response;
  }
  Future<dynamic> editProfileData(dynamic data) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.patchAPI(
      url: AppUrl.editProfileData,
      data: data,
    );
    return response;
  }
}