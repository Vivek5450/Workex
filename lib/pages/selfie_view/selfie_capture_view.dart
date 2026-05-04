import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/custom_camera.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_confirmation_box.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/preview_camera_view.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/preview_selfie_view.dart';

class SelfieCaptureView extends StatefulWidget {
   SelfieCaptureView({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  State<SelfieCaptureView> createState() => _SelfieCaptureViewState();
}

class _SelfieCaptureViewState extends State<SelfieCaptureView> {
  ProfileController profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> profileController.showCaptureView.value
          ? CameraScreen(
              camera: profileController.frontCamera!,
              onCapturePhoto: (String path) {
                profileController.updateCapturePhoto(path,widget.currentIndex);
              },
            )
          : PreviewCamera(imagePath: profileController.capturePhotoPath.value),
    );
  }
}
