import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class MyShiftRepository {

  Future<dynamic> getShiftDetail(String empId) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI('${AppUrl.shiftList}$empId/list_shift_assigned_to_employee/');
    return response;
  }
}