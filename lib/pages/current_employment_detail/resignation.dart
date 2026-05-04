import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/resignation_controller.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/apply_button.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/apply_for_resignation.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class Resignation extends StatefulWidget {
  const Resignation({super.key});

  @override
  State<Resignation> createState() => _ResignationState();
}

class _ResignationState extends State<Resignation> {
  final ResignationController resController = Get.put(ResignationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBlue,
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back, color: kWhiteColor),
        ),
        title: Obx(() => AppRegularTextView(
              text: resController.resignation.value,
              textColor: kWhiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )),
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppRegularTextView(
                text: resController.howitworks.value,
                textColor: kTextBlackColor,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 20),
              stepsResignation(
                resController.arrayStaffItem1Resignation.value,
                resController.arrayStaffItem1Text.value,
              ),
              const SizedBox(height: 15),
              stepsResignation(
                resController.arrayStaffItem2Resignation.value,
                resController.arrayStaffItem2Text.value,
              ),
              const SizedBox(height: 15),
              stepsResignation(
                resController.arrayStaffItem3Resignation.value,
                resController.arrayStaffItem3Text.value,
              ),
              const Spacer(),
              ApplyButton(
                label: resController.applyButtonResignation.value,
                onPressed: () {

                  Get.to(
                    () => const ApplyForResignation(),
                    transition: Transition.downToUp,
                  );

                },
              ),
              const SizedBox(
                height: 10,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget stepsResignation(String iconUrl, String stepText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (iconUrl.isNotEmpty)
          Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.only(top: 5),
            child: Image.network(iconUrl, height: 25),
          ),
        if (iconUrl.isNotEmpty) const SizedBox(width: 15),
        Expanded(
          child: Text(
            stepText,
            style: TextStyle(fontSize: 12.5, color: kGreyColor5, height: 1.1),
          ),
        ),
      ],
    );
  }
}
