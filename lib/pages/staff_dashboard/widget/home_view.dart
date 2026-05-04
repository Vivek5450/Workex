import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/main.dart' as app;
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/current_employment_detail.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_dashboard_view.dart';
import 'package:workex_jobs_flutter/pages/my_shift/my_shift_dashboard_card.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/register_selfie_dashboard_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/clock_in_out_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/custom_app_bar.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/employment_card_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/request_role_pending_card.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class HomeView extends StatefulWidget {
  const HomeView({
    super.key,
  });

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final DashboardController controller = Get.put(DashboardController());
  final UserPreferencesController userPreferencesController =
      Get.put(UserPreferencesController());

  @override
  void initState() {
    //controller. fetchUserRole();
    ever(userPreferencesController.selectedLocale, (_) {
      //controller.fetchUserRole();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Obx(
      () => LoadingOverlay(
        showLoader: controller.showLoadingIndicator.value,
        child: Scaffold(
            appBar: const CustomAppBar(
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.employeeData.length,
                      itemBuilder: (context, index) {
                        final employee = controller.employeeData[index];
                        return GestureDetector(
                          onTap: () {
                            Get.to(() =>
                                CurrentEmploymentDetail(employee: employee));
                          },
                          child: EmploymentDetailsView(),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    controller.arrPendingRoleList.isNotEmpty
                        ? const RequestRolePendingCard()
                        : const SizedBox.shrink(),
                    const SizedBox(height: 10),
                    Obx(() {
                      return controller.isPhotoAttendanceConfig.value &&
                              userPreferencesController.showSelfieCard.value
                          ? const RegisterSelfieDashboardView()
                          : const SizedBox.shrink();
                    }),
                    // controller.isPhotoAttendanceConfig.value && controller.isLocationAttendanceConfig.value ?
                    const SizedBox(height: 10,),
                    ClockInOutView(
                      onClockButtonTap: () {
                      },
                    ),
                    const SizedBox(height: 20),
                    const MyLeaveView(),
                    const SizedBox(height: 20),
                    const MyShiftDashboardCard()
                  ],
                ),
              ),
            ),
            bottomNavigationBar: controller.isClockInStarted.value
                ? Container(
                    height: 80,
                    // Set proper height
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    // Add padding
                    decoration: const BoxDecoration(
                      color: kWhiteColor,
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16)), // Rounded corners
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CircularProgressIndicator(
                          color: kDoneButtonColor, // Customize as needed
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        AppRegularTextView(
                          text: 'Loading,Please Wait',
                          fontSize: 20,
                        )
                      ],
                    ),
                  )
                : null),
      ),
    );
  }
}
