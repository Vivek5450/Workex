import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class DashboardRepository {
  Future<dynamic> getStaffHomePageSummary() async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      AppUrl.getStaffHomePageSummary,
    );
    return response;
  }

  Future<dynamic> getStaffBasicDetails() async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      AppUrl.getStaffBasicDetails,
    );
    return response;
  }

  Future<dynamic> getMarketPlaceCompanyDetails(
      {required String employmentStatus, required String? hrmsRole}) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    String url = hrmsRole != null
        ? "${AppUrl.getUserRoles}&employment_status=$employmentStatus&hrms_role=$hrmsRole"
        : "${AppUrl.getUserRoles}&employment_status=$employmentStatus";

    final dynamic response = await apiService.getAPI(url);
    return response;
  }

  Future<dynamic> getAttendanceReport({
    required String startDate,
    required String endDate,
    required int page, // Added page parameter
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      '${AppUrl.getAttendanceReport}?start_date=$startDate&end_date=$endDate&page=$page&page_size=15',
    );
    return response;
  }

  Future<dynamic> getActiveAttendanceShift() async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      AppUrl.getActiveAttendanceShift,
    );
    return response;
  }

  Future<dynamic> getOverTimeList({
    required String? ledgerID,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      '${AppUrl.getOverTimeList}?attendance_ledger_ids=$ledgerID',
    );
    return response;
  }

  // Future<dynamic> getFaceLists({
  //   required String? empId,
  // }) async {
  //   ApiManager apiService = await ApiManager.hrmsApiInstance;
  //
  //   final dynamic response = await apiService.getAPI(
  //     '${AppUrl.getFaceLists}?employee_id=$empId',
  //   );
  //   return response;
  // }

  Future<dynamic> getLateFineLists({
    required String? ledgerID,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      '${AppUrl.getLateFineLists}?attendance_ledger_ids=$ledgerID',
    );
    return response;
  }

  Future<dynamic> switchUserRole({
    required dynamic data,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.switchUserRole,
      data: data,
    );
    return response;
  }

  Future<dynamic> markAttendance({
    required dynamic data,
    required String ledgerID,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.putAPI(
      url: '${AppUrl.markAttendance}$ledgerID/mark_attendance/',
      data: data,
    );
    return response;
  }

  Future<dynamic> adjustClockInTime(dynamic data) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.postAPI(
      url: AppUrl.adjustClockInTime,
      data: data,
    );
    return response;
  }

  Future<dynamic> uploadSingleSelfie(dynamic data) async {
    ApiManager apiService = await ApiManager.apiV2Instance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.uploadSingleSelfie,
      data: data,
      isFormData: true,
    );
    return response;
  }

  Future<dynamic> acceptStaffInvitation(dynamic data, String empId) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    String url = '';
    String tempToken = await TokenStorage().getTempUserToken();

    if (tempToken.isNotEmpty) {
      url = '${AppUrl.acceptStaffInvitation}$empId/update_employee_request/';
    } else {
      url =
          '${AppUrl.acceptStaffInvitation}$empId/update_employee_request_marketplace_token/';
    }

    final dynamic response = await apiService.patchAPI(
      url: url,
      data: data,
    );
    return response;
  }
}
