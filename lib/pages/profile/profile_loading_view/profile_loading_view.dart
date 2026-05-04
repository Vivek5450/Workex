import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ProfileLoadingView extends StatefulWidget {
  const ProfileLoadingView({super.key});

  @override
  State<ProfileLoadingView> createState() => _ProfileLoadingViewState();
}

class _ProfileLoadingViewState extends State<ProfileLoadingView> {
  UserPreferencesController userPreferences =
      Get.find<UserPreferencesController>();

  @override
  void initState() {
    super.initState();
    userPreferences.getLastLoginRole();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
        ()=> Scaffold(
        body:
           Container(
             color: kWhiteColor,
             child: Center(
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [
                   _circleAvatar(),
                   const SizedBox(height: 100),
                   Text(
                     ' ${userPreferences.userName.value} ${AppLocalizations.of(context)!.label_loading_profile}',
                     style: TextStyle(
                         fontSize: 12,
                         fontWeight: FontWeight.bold,
                         color: kGreyColor5),
                     textAlign: TextAlign.center,
                   ),
                   const SizedBox(height: 5),
                   const CircularProgressIndicator(color: kBlueColor,)
                   // Text(
                   //   ' ${userPreferences.companyName.value} ',
                   //   style: const TextStyle(
                   //     fontSize: 18,
                   //     fontWeight: FontWeight.bold,
                   //   ),
                   //   textAlign: TextAlign.center,
                   // ),
                   // Text(
                   //   ' ${Utils().getBusinessRoleSelected(userPreferences.userRole.value)} ',
                   //   //' ${userPreferences.userRole.value}',
                   //   style: const TextStyle(
                   //       fontSize: 15, fontWeight: FontWeight.bold),
                   //   textAlign: TextAlign.center,
                   // ),
                 ],
               ),
             ),
           ),
      ),
    );
  }

  Widget _circleAvatar() {
    return Obx(
      ()=> CircleAvatar(
        radius: 50,
        backgroundImage: userPreferences.userProfilePic.value.isNotEmpty
            ? NetworkImage(
                userPreferences.userProfilePic.value,
              )
            : null,
      ),
    );
  }
}
