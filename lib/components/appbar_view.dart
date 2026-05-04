import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_view/profile.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class AppbarView extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  final DashboardController controller = Get.find<DashboardController>();

  AppbarView({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      automaticallyImplyLeading: false,
      backgroundColor: kBlue,
      title: Text(
        title,
        style: const TextStyle(fontSize: 18, color: kWhiteColor),
      ),
      actions:[
        circleAvatar()
      ]);
  }

  Widget circleAvatar() {
    return Obx(() => Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: () {
          Get.to(() => const Profile());
        },
        child: CircleAvatar(
          radius: 17,
          backgroundImage: controller.userProfilePic.value.isNotEmpty
              ? NetworkImage(controller.userProfilePic.value)
              : null,
        ),
      ),
    ));
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}