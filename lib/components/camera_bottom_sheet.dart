import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/components/permission_grant_button.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';

class ImagePickerBottomSheet {
  final ProfileController controller = Get.put(ProfileController());


  void show({required int index, required void Function(ImageSource) onImagePicked}) {
    Get.bottomSheet(
      Container(
        height: 140,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Please Select an option'),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.camera, size: 30),
                      onPressed: ()  {
                        controller.redirectToPermissionManager(index);
                        Get.back(); // Close the bottom sheet
                      },
                    ),
                    const Text("Camera"),
                  ],
                ),
                const SizedBox(width: 20),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.photo, size: 30),
                      onPressed: () {
                        controller.pickSelfieFromGallery(index);
                        Get.back(); // Close the bottom sheet
                      },
                    ),
                    const Text("Gallery"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}
