import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/check_user_role_staff_controller.dart';
import 'package:workex_jobs_flutter/model/check_user_role_staff/check_user_role_staff_reponse_model.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class NewStaffRequestPageView extends StatefulWidget {
  const NewStaffRequestPageView({super.key});

  @override
  State<NewStaffRequestPageView> createState() =>
      _NewStaffRequestPageViewState();
}

final CheckUserRoleStaffController checkUserRoleStaffController =
    Get.put(CheckUserRoleStaffController());

class _NewStaffRequestPageViewState extends State<NewStaffRequestPageView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkUserRoleStaffController.checkUserRoleStaff();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LoadingOverlay(
        showLoader: checkUserRoleStaffController.showLoadingIndicator.value,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                headerText(),
                Expanded(
                  child: ListView.builder(
                    itemCount: checkUserRoleStaffController
                        .arrCheckUserRoleStaff.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          requestCard(checkUserRoleStaffController
                              .arrCheckUserRoleStaff[index])
                        ],
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget headerText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('You have been added as a staff',
              style: TextStyle(fontSize: 28, height: 1.1, color: kCardBgColor)),
          SizedBox(
            height: 10,
          ),
          AppRegularTextView(
            text: 'Please read the info carefully and proceed',
            textColor: kTextBlackColor,
            fontWeight: FontWeight.w100,
          )
        ],
      ),
    );
  }

  Widget requestCard(Roles arrCheckUserRoleStaff) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: kCardBgColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Hey ${arrCheckUserRoleStaff.employee?.user?.name ??''},',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: kWhiteColor),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                '${arrCheckUserRoleStaff.employee?.reportingTo?.name ?? ''} has invited you to join them on Workex app. mark your attendance and track your payments as ${arrCheckUserRoleStaff.employee?.designation?.displayName ??''} at ${arrCheckUserRoleStaff.company?.popularName ??''}',
                style: const TextStyle(
                    fontSize: 12,
                    color: kWhiteColor,
                    fontWeight: FontWeight.w100),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  acknowledgeButton(
                      'Reject', kWhiteColor, kTextBlackColor, () {
                    checkUserRoleStaffController.acceptStaffInvitation(arrCheckUserRoleStaff, isAccepted: false);
                  }),
                  const SizedBox(
                    width: 10,
                  ),
                  acknowledgeButton('Accept', kGreenColor, kWhiteColor, () {
                    checkUserRoleStaffController.acceptStaffInvitation(arrCheckUserRoleStaff, isAccepted: true);
                  })
                ],
              )
            ],
          )),
    );
  }

  Widget acknowledgeButton(
      String label, Color btnColor, Color textColor, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(4)))),
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Text(label, style: TextStyle(color: textColor)),
      ),
    );
  }
}
