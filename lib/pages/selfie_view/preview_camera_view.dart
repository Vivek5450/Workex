import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/selfie_register_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class PreviewCamera extends StatefulWidget {
  final String imagePath;
  final bool isFromAttendance;

  const PreviewCamera({
    super.key,
    required this.imagePath,
    this.isFromAttendance = false,
  });

  @override
  State<PreviewCamera> createState() => _PreviewCameraState();
}

class _PreviewCameraState extends State<PreviewCamera> {
  ProfileController controller = Get.find<ProfileController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("Preview Camera View");
  }
  @override
  Widget build(BuildContext context) {
    return  Obx(
        ()=> LoadingOverlay(
          showLoader: controller.showLoadingIndicator.value,
          child: Scaffold(
            body: SingleChildScrollView(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      headerText(),
                      const SizedBox(height: 20),
                      capturePhoto(),
                      const SizedBox(height: 20),
                      buttonImageCheck(
                        'NOT YOU? RETAKE PHOTO',
                        kWhiteColor,
                        kBlueColor,
                        iconData: Icons.camera_alt,
                        iconColor: kBlueColor,
                        index: 0,
                        onPressedWithIndex: (int index) {
                          controller.updateCaptureView();
                        },
                      ),
                      const SizedBox(height: 20),
                      buttonImageCheck(
                        'SUBMIT',
                        kGreenColor,
                        kWhiteColor,
                        onPressed: () {
                          controller.showLoadingIndicator.value = false;
                          if (widget.isFromAttendance) {
                            Get.back(result: widget.imagePath);
                          } else {
                            controller.uploadSingleSelfie(widget.imagePath);
                          }
                        },
                      ),

                    ],
                  ),
                ),
              ),
            ),
                ),
        ),
    );
  }

  Widget headerText() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(6)),
        color: kBlueColor,
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: AppRegularTextView(
          text: 'Photo captured, please review and submit',
          textColor: kWhiteColor,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget capturePhoto() {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: widget.imagePath.isNotEmpty
          ? Image.file(
              File(widget.imagePath),
              fit: BoxFit.contain,
            )
          : const Text('No image available'),
    );
  }

  Widget buttonImageCheck(
    String text,
    Color buttonColor,
    Color textColor, {
    IconData? iconData,
    Color? iconColor,
    VoidCallback? onPressed,
    void Function(int)? onPressedWithIndex,
    int? index,
  }) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),
        onPressed: () {
          controller.showLoadingIndicator.value = true;
          if (index != null && onPressedWithIndex != null) {
            onPressedWithIndex(index);
          } else if (onPressed != null) {
            onPressed();
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconData != null)
              Padding(
                padding: const EdgeInsets.only(right: 5),
                child: Icon(iconData, color: iconColor),
              ),
            AppRegularTextView(
              text: text,
              textColor: textColor,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
