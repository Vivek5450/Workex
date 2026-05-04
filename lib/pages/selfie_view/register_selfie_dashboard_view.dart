import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/components/register_selfie_bottom_sheet.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class RegisterSelfieDashboardView extends StatefulWidget {
  const RegisterSelfieDashboardView({super.key});

  @override
  State<RegisterSelfieDashboardView> createState() => _RegisterSelfieDashboardViewState();
}

class _RegisterSelfieDashboardViewState extends State<RegisterSelfieDashboardView> {
  final ProfileController controller = Get.put(ProfileController());

  String? id;

  @override
  Widget build(BuildContext context) {
    return Obx(()=> _registerCard(id));
  }

  Widget _registerCard(String? id) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: kCardBgColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(alignment: Alignment.topRight, child: _importantBox()),
            _customTile(),
            const SizedBox(height: 5),
            _registerButton(id),
          ],
        ),
      ),
    );
  }

  Widget _importantBox() {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: kWarningColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: const AppRegularTextView(
          text: 'IMPORTANT',
          textColor: kWhiteColor,
          fontSize: 8.5,
          fontWeight: FontWeight.bold,
        ));
  }

  Widget _customTile() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          // Fix extra spacing
          leading: Container(
            width: 50, // Set fixed width
            height: 50, // Set fixed height
            decoration: BoxDecoration(
              // Background color
              border: Border.all(color: kWhiteColor),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.camera_alt_outlined,
                color: kWhiteColor, size: 30),
          ),
          title: AppRegularTextView(
            text: controller.pendingVerificationTitle(),
            fontWeight: FontWeight.bold,
            textColor: kWhiteColor,
            fontSize: 18,
          ),
          subtitle:  AppRegularTextView(
            text: controller.pendingVerificationSubTitle(),
            textColor: kWhiteColor,
            fontSize: 12,
            allowEllipsis: false,
          )),
    );
  }

  Widget _registerButton(String? id) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SizedBox(
        width: double.infinity,
        height: 40,
        child: ElevatedButton.icon(
          icon: const Icon(Icons.camera_alt_outlined, color: kWhiteColor),
          style: ElevatedButton.styleFrom(
            backgroundColor: kApplyButtonGreen,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          onPressed: () => controller.openSelfieRegisterView(),
          label:  AppRegularTextView(
            text: controller.buttonTextVerificationStatus(),
            fontSize: 15,
            fontWeight: FontWeight.bold,
            textColor: kWhiteColor,
          ),
        ),
      ),
    );
  }
}
