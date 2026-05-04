import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class LeaveRepository {

  Future<dynamic> getLeaveListing(String empId, int page) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      '${AppUrl.leaveListing}?employee_id=$empId&page_number=$page&page_size=15',
    );
    return response;
  }

  Future<dynamic> getLeaveConfig(String empId) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI('${AppUrl.leaveConfig}?employee_id=$empId',);
    return response;
  }

  Future<dynamic> applyLeave(dynamic data) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.postAPI(
      url: AppUrl.applyLeave,
      data: data,
    );
    return response;
  }
  Future<dynamic> cancelLeave(String id) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    String url = '${AppUrl.cancelLeave}$id/cancel_leave_request/';
    final dynamic response = await apiService.deleteAPI(url);
    return response;
  }
}
