import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/components/bottom_navigation_bar_widget.dart';
import 'package:workex_jobs_flutter/components/bottom_tabs.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class StaffDashboardView extends StatefulWidget {
  const StaffDashboardView({super.key});

  @override
  State<StaffDashboardView> createState() => _StaffDashboardViewState();
}


class _StaffDashboardViewState extends State<StaffDashboardView> {
  final UserPreferencesController userController =
      Get.put(UserPreferencesController());

  DashboardController controller=Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Obx(
      () => Scaffold(
        body: Container(
          color: kWhiteColor,
          child: IndexedStack(
            index: userController.selectedBottomTabIndex.value,
            children: <Widget>[
              for (final tabItem in TabNavigationItem.items(context)) tabItem.page,
            ],
          ),
        ),
        bottomNavigationBar:
            BottomNavigationBarWidget(userPreferences: userController),
      ),
    ));
  }
}
