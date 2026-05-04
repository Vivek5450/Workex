import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class AttendanceRepository {


  Future<dynamic> getRegularisedAttendanceDetail({
    required String attendanceLedgerId,
  }) async {

    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.getAPI(
      '${AppUrl.regularisedAttendanceDetail}?attendance_ledger_id=$attendanceLedgerId&page=1&page_size=1',
    );
    return response;
  }
}