import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/bottom_tabs.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({
    super.key,
    required this.userPreferences,
  });

  final UserPreferencesController userPreferences;

  @override
  State<BottomNavigationBarWidget> createState() => _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> BottomNavigationBar(
          backgroundColor: kWhiteColor,
          type: BottomNavigationBarType.fixed,
          unselectedFontSize: 10,
          selectedFontSize: 10,
          elevation: 5,
          items: [
            for (final tabItem in TabNavigationItem.items(context))
              BottomNavigationBarItem(
                icon: tabItem.icon,
                label: tabItem.title,
              ),
          ],
          currentIndex: widget.userPreferences.selectedBottomTabIndex.value,
          selectedItemColor: kDoneButtonColor,
          showUnselectedLabels: true,
          unselectedItemColor: kGreyColor5,
          onTap: (int index) => widget.userPreferences.onDashboardPageChange(index: index),
        ),
    );
  }
}
