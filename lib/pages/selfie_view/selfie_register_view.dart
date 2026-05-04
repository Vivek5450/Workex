import 'dart:io';

import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/components/camera_bottom_sheet.dart';
import 'package:workex_jobs_flutter/components/dotted_border_container.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/register_face_response_model.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/remove_face_alert_box.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/home_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class SelfieRegisterView extends StatefulWidget {
  const SelfieRegisterView({super.key});

  @override
  State<SelfieRegisterView> createState() => _SelfieRegisterViewState();
}

class _SelfieRegisterViewState extends State<SelfieRegisterView> {
  final ProfileController profileController = Get.put(ProfileController());
  UserPreferencesController userPreferencesController =
  Get.find<UserPreferencesController>();
  DashboardController dashboardController =
  Get.find<DashboardController>();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  Future.delayed(const Duration(seconds: 1),() {
    userPreferencesController.getFaceList();
  },);

  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Register photo'),
        leading: IconButton(onPressed: (){
          profileController.redirectToDashboardView();
        }, icon: const Icon(Icons.arrow_back)),
      ),
      body: Obx(
          ()=> LoadingOverlay(
            showLoader: profileController.showLoadingIndicator.value,
            child: SingleChildScrollView(
            child: Column(
              children: [
                selfieVerificationBox(),
                const SizedBox(height: 20),
                _uploadPhoto(),
              ],
            ),
                    ),
          ),
      ),
    );
  }

  Widget _uploadPhoto() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: 0.76,
        children: List.generate(
            userPreferencesController.totalCount.value >= userPreferencesController.minimumRegisteredFaceRequired.value
                ? userPreferencesController.totalCount.value
                : userPreferencesController.minimumRegisteredFaceRequired.value,
                (index) {
              return GestureDetector(
                onTap: () {
                  if(userPreferencesController.minimumRegisteredFaceRequired.value != userPreferencesController.totalCount.value){
                    profileController.redirectToPermissionManager(index);
                  }
                },
                child: Obx(() {
                  final bool hasImage = index < userPreferencesController.arrFaceList.length;
                  final String? imageFile = hasImage ? userPreferencesController.arrFaceList[index].faceUrl : null;
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: (imageFile == null || imageFile.isEmpty)
                    ? DottedContainer(
                        height: 250,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt,
                                  size: 40, color: kPrimaryColor),
                              const SizedBox(height: 5),
                              Text(
                                "Click & Upload Photo",
                                style: TextStyle(
                                    color: kPrimaryColor, fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              imageFile,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Center(
                                child: Icon(Icons.error, color: kWarningColor),
                              ),
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(
                                    child: CircularProgressIndicator());
                              },
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: GestureDetector(
                              onTap: () {
                                removeFaceAlertBox(context, index);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 2, color: kGreyColor5),
                                  color: kOffWhiteColor,
                                  shape: BoxShape.circle,
                                ),
                                padding: const EdgeInsets.all(4),
                                child: Icon(Icons.close,
                                    color: kGreyColor5, size: 15),
                              ),
                            ),
                          ),
                          Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                width: 190,
                                decoration: BoxDecoration(
                                  color: profileController.photoBackgroundColor(index) ,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 1),
                                  child: Text(
                                     profileController.photoVerification(index) ,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(color: kWhiteColor,fontSize: 12),
                                  ),
                                ),
                              ))
                        ],
                      ),
              );
            }),
          );
        }),
      ),
    );
  }

  Widget selfieVerificationBox() {
    return Obx(() {
      if (profileController.isVerified.value) return const SizedBox.shrink();
      final status = profileController.getSelfieVerificationStatus();
      IconData? icon;
      Color? boxColor;
      String? titleText;
      String? subtitle;

      switch (status) {
        case 'in_verification':
          icon = Icons.timer;
          boxColor = kOrangeColor;
          titleText = 'Selfies under verification.';
          break;
        case 'selfie_upload_pending':
          icon = Icons.warning_amber;
          boxColor = Colors.red;
          titleText = 'Selfie Upload Pending';
          subtitle =
              'Please upload your selfie to complete Attendance Verification';
          break;
        case 'approved':
          icon = Icons.check_circle;
          boxColor = kGreenColor;
          titleText = 'Selfie Attendance Verification has been completed!';
          break;
        case 'selfie_upload_pending_rejected':
          icon = Icons.warning_amber;
          boxColor = kRedCoral;
          titleText = 'Selfie Upload Pending';
          subtitle =
              'Please upload your selfie to complete Attendance Verification';
          break;
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Container(
          decoration: BoxDecoration(
            color: boxColor,
            borderRadius: const BorderRadius.all(Radius.circular(4)),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8), // Add some padding for spacing
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center, // Align content properly
            children: [
              Icon(icon, color: kWhiteColor), // Leading icon
              const SizedBox(width: 8), // Space between icon and text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start
                  mainAxisSize: MainAxisSize.min, // Prevents extra space
                  children: [
                    if (titleText != null)
                      AppRegularTextView(
                        textColor: kWhiteColor,
                        text: titleText,
                        fontSize: 12,
                      ),
                    if (subtitle != null)
                      AppRegularTextView(
                        text: subtitle,
                        textColor: kWhiteColor,
                        fontSize: 11,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
