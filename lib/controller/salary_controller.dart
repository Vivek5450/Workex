import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/salary/salary_history_detail_response_model.dart';
import 'package:workex_jobs_flutter/model/salary/salary_history_detail_response_model.dart' as salary_history_detail;
import 'package:workex_jobs_flutter/model/salary/salary_history_response_model.dart';
import 'package:workex_jobs_flutter/model/salary/salary_history_response_model.dart'
    as salary_history;
import 'package:workex_jobs_flutter/repositry/salary/salary_repository.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';

class SalaryController {
  RxBool showLoadingIndicator = false.obs;

  SalaryRepository repository = SalaryRepository();

  RxList<salary_history.Data> arrSalaryHistory = <salary_history.Data>[].obs;
  RxList<salary_history_detail.Data> arrSalaryHistoryDetail = <salary_history_detail.Data>[].obs;

  RxString payOutStructureId=''.obs;

  UserPreferencesController userPreferencesController =Get.find<UserPreferencesController>();

  Future<void> getSalaryHistory({int selectedIndex = 0}) async {
    try {
      showLoadingIndicator.value = true;

      final dynamic response = await repository.salaryHistory();

      SalaryHistoryResponseModel responseModel =
      SalaryHistoryResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrSalaryHistory.clear();
        arrSalaryHistory.assignAll(responseModel.data);

        // Check if arrSalaryHistory is not empty
        if (arrSalaryHistory.isNotEmpty) {
          // Check if the selectedIndex is valid
          if (selectedIndex >= 0 && selectedIndex < arrSalaryHistory.length) {
            // Set the payOutStructureId to the selected index's id
            payOutStructureId.value = arrSalaryHistory[selectedIndex].id;
          } else {
            payOutStructureId.value = arrSalaryHistory.first.id;
          }
        }
      }
      showLoadingIndicator.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      // Handle other types of errors (e.g., network errors)
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }


  Future<void> getSalaryHistoryDetail() async {
    try {
      showLoadingIndicator.value = true;

      String emp_id = await userPreferencesController.getHRMSEmpId();
      String payout_structure_id = payOutStructureId.value;

      final dynamic response = await repository.salaryHistoryDetails(emp_id, payout_structure_id);

      SalaryHistoryDetailResponseModel responseModel =
      SalaryHistoryDetailResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrSalaryHistoryDetail.clear();
        arrSalaryHistoryDetail
            .assignAll(responseModel.data != null ? [responseModel.data!] : []);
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
}
