import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class CheckUserRoleStaffRepository {


  Future<dynamic> checkUserRoleStaff() async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI(AppUrl.checkForUserRoleStaff);
    return response;
  }

  Future<dynamic> acceptStaffInvitation(dynamic data, String empId) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.patchAPI(
      url: '${AppUrl.acceptStaffInvitation}$empId/update_employee_request/',
      data: data,
    );
    return response;
  }
}