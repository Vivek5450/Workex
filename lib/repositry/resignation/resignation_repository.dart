import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class ResignationRepository {
  Future<dynamic> applyResignation({
    dynamic data,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.postAPI(
        data: data,
        url: AppUrl.applyResignation
    );
    return response;
  }

  Future<dynamic> requestResignationDetail(String id) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI('${AppUrl.requestResignationDetail}$id/get_off_boarding_request_by_employee_id/',);
    return response;
  }
}