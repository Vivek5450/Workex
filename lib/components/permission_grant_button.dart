import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class PermissionGrantButton extends StatelessWidget {
  final ProfileController controller = Get.find<ProfileController>();
  PermissionGrantButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Align(
          alignment: Alignment.bottomCenter, child: grantButton(context, 0)),
    );
  }

  Widget grantButton(BuildContext context, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: kBlue),
        onPressed: () {

          controller.requestCameraPermission(context, index);
        },
        child: const AppRegularTextView(
          text: 'GRANT CAMERA PERMISSION',
          textColor: kWhiteColor,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
