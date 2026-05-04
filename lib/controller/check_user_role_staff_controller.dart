import 'dart:convert';

import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/auth_controller.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/check_user_role_staff/check_user_role_staff_reponse_model.dart';
import 'package:workex_jobs_flutter/model/hrms_login/hrms_login_response_model.dart';
import 'package:workex_jobs_flutter/model/staff_invitation/accept_staff_invitation_response_model.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_loading_view/profile_loading_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/staff_dashboard_view.dart';
import 'package:workex_jobs_flutter/repositry/check_user_role_staff_repository/check_user_role_staff_repository.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';

class CheckUserRoleStaffController extends GetxController {
  RxBool showLoadingIndicator = false.obs;
  final CheckUserRoleStaffRepository _repository =
      CheckUserRoleStaffRepository();

  RxList<Roles> arrCheckUserRoleStaff = <Roles>[].obs;

  UserPreferencesController userPreferencesController =
      Get.find<UserPreferencesController>();

  Future<void> checkUserRoleStaff() async {
    try {
      final dynamic response = await _repository.checkUserRoleStaff();
      CheckUserRoleStaffResponseModel responseModel =
          CheckUserRoleStaffResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrCheckUserRoleStaff.clear();
        arrCheckUserRoleStaff.assignAll(responseModel.data?.roles ?? []);
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> acceptStaffInvitation(Roles arrCheckUserRoleStaff,{required bool isAccepted}) async {
    try {
      showLoadingIndicator.value = true;
      String? empId = arrCheckUserRoleStaff.employee?.id;

      var data = {
        "approval_status": isAccepted,
        "login_source": AppConstant.loginSource
      };
      final dynamic response =
          await _repository.acceptStaffInvitation(data, empId!);

      AcceptStaffInvitationResponseModel responseModel =
          AcceptStaffInvitationResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {

        if(isAccepted == false){
          await checkUserRoleStaff();
        }

        await userPreferencesController
            .cacheUserPropertiesFromRole(responseModel);
        showLoadingIndicator.value = false;


        userPreferencesController.setUserRoleID(arrCheckUserRoleStaff.id?? '');

        userPreferencesController
            .setUserRole(arrCheckUserRoleStaff.role?? '');

        userPreferencesController.setUserName(
            arrCheckUserRoleStaff.employee?.user?.name ?? '');

        userPreferencesController.setUserCompanyName(arrCheckUserRoleStaff.company?.popularName ?? '');


        userPreferencesController.getUserDetails().then((value) {
          Get.to(() => const StaffDashboardView());
        });
      }
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }
}
