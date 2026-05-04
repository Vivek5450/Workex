import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class ProfilePicture extends StatefulWidget {
  const ProfilePicture({super.key});

  @override
  State<ProfilePicture> createState() => _ProfilePictureState();
}

class _ProfilePictureState extends State<ProfilePicture> {
   final UserPreferencesController controller = Get.put(UserPreferencesController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(onPressed: Get.back, icon: const Icon(Icons.close)),
        titleSpacing: 0,
        title:  Text('Profile Photo',style: TextStyle(color:kGreyColor6),),
      ),
      body: Center(child: _circleAvatar()),
    );
  }

   Widget _circleAvatar() {
  return Obx(() => Stack(
        children: [
          CircleAvatar(
            radius: 150,
            backgroundImage: controller.userProfilePic.value.isNotEmpty
                ? NetworkImage(controller.userProfilePic.value)
                : null,
          ),

        ],
      ));
}
}