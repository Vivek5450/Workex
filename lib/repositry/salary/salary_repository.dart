import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class SalaryRepository {


  Future<dynamic> salaryHistory()async{
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI(
      AppUrl.salaryHistory,
    );
    return response;
  }
  Future<dynamic> salaryHistoryDetails(String emp_id, String payout_structure_id)async{
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI(
      '${AppUrl.salaryHistoryDetails}?employee_id=$emp_id&payout_structure_id=$payout_structure_id',
    );
    return response;
  }
}