import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/my_shift/my_shift_detail_response_model.dart';
import 'package:workex_jobs_flutter/model/my_shift/my_shift_detail_response_model.dart' as shift_detail;
import 'package:workex_jobs_flutter/repositry/my_shift/my_shift_repository.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';

class MyShiftController extends GetxController {
  RxBool showLoadingIndicator = false.obs;
  final MyShiftRepository _repository = MyShiftRepository();
  UserPreferencesController userPreferencesController =
      Get.find<UserPreferencesController>();

  RxList<shift_detail.Data> arrShiftDetails = <shift_detail.Data>[].obs;

  Future<void> getShiftDetail() async {
    try {
      String empId = await userPreferencesController.getHRMSEmpId();
      final dynamic response = await _repository.getShiftDetail(empId);

      MyShiftDetailResponseModel responseModel =
          MyShiftDetailResponseModel.fromJson(response);
      if (responseModel.code == responseSuccess) {

        arrShiftDetails.clear();
        arrShiftDetails.assignAll(responseModel.data ?? []);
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
