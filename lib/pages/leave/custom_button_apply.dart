import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';


class CustomButtonApply extends StatelessWidget {
  const CustomButtonApply({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final LeaveController controller =Get.find<LeaveController>();
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: kApplyButtonGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        onPressed: onPressed,
        child:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 110,vertical: 15),
          child: Text(
            controller.applyLeaveLabel.value,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: kWhiteColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
