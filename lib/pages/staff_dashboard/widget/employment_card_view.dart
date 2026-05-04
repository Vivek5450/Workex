import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/current_employment_detail.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/theme/text_style.dart';

class EmploymentDetailsView extends StatelessWidget {
  EmploymentDetailsView({
    super.key,
  });

  final DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.selectedCompanyName.value.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: kCardBgColor,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(
                        right: 18, left: 8, top: 8, bottom: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: kWhiteColor),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Image.asset(
                      Assets.icPostedJobIcon,
                      color: kWhiteColor,
                      height: 30,
                      width: 30,
                    ),
                  ),
                  Obx(() {
                   return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppRegularTextView(
                          text: controller.getLabelEmploymentDetails(),
                          textColor: kWhiteColor,
                          fontSize: 18,
                        ),
                        const SizedBox(height: 3),
                        empTitleView(
                            text: controller.getLabelCurrentEmployer()),
                        empSubTitleView(
                          text: controller.selectedCompanyName.value,
                        ),
                        const SizedBox(height: 10),
                        Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  empTitleView(
                                      text: controller.getLabelJoiningDate()),
                                  empSubTitleView(
                                      text: controller.joiningDate.value),
                                ],
                              ),
                              const SizedBox(width: 30),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  empTitleView(text: 'CRN'),
                                  empSubTitleView(text: controller.crnNo.value),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  })
                ],
              ),
            )
          : const Center(
              child: AppRegularTextView(text: 'No Data Found'),
            ),
    );
  }

  Widget empTitleView({required String text}) {
    return AppRegularTextView(
      text: text,
      fontSize: 12,
      textColor: kGreyColor3,
    );
  }

  Widget empSubTitleView({required String text}) {
    return AppRegularTextView(
      text: text,
      textColor: kWhiteColor,
      fontSize: 12,
      fontWeight: FontWeight.bold,
    );
  }
}
