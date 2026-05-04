import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/auth_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/extensions.dart';

import '../utils/theme/text_style.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Function onPressed;
  final AuthController controller = Get.put(AuthController());
   CustomButton({super.key, required this.title, required this.onPressed });

  @override
  Widget build(BuildContext context) {
    return  Padding(
        padding: const EdgeInsets.only(top: 8.0, bottom: 8),
        child: Container(
          margin: const EdgeInsets.only(left: 16, right: 16),
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          decoration: BoxDecoration(
              color: kButtonGreenColor,
              borderRadius: BorderRadius.circular(6),
             ),
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Text(
              title,
              style: kBold1BlackTextStyle().apply(color: kWhiteColor,),
            ),
          ),
        ).ripple(onPressed, borderRadius: BorderRadius.circular(35)),
      );
  }
}
