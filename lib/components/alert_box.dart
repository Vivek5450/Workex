import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

void showLogoutDialog(BuildContext context,UserPreferencesController controller) {
final ProfileController profileController = Get.find<ProfileController>();
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        contentPadding: const EdgeInsets.only(left: 15,top: 15),
        backgroundColor: kWhiteColor,
        content: const Text("Are you sure you want to logout ?",style: TextStyle(fontSize: 16),),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child:  Obx(()=> Text(profileController.noButtonLabel.value, style: const TextStyle(color: kBlue))),
          ),
          TextButton(
            onPressed: () {
                Navigator.of(context).pop();
                controller.doLogout();
            },
            child:  Obx(()=> Text(profileController.yesButtonLabel.value, style: const TextStyle(color: kBlue))),

          ),
        ],
      );
    },
  );
}
