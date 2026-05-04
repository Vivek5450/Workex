import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  UserPreferencesController userPreferences =
      Get.find<UserPreferencesController>();

  @override
  void initState() {
    super.initState();
    userPreferences.checkUserAlreadyLoggedIn();

  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    LocalizationService.init(context); // ✅ Initialize here
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          Assets.icAppLogo,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
