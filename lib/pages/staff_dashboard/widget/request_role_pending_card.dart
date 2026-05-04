import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/model/company_details/market_palace_company_details_response_model.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class RequestRolePendingCard extends StatefulWidget {
  const RequestRolePendingCard({super.key});

  @override
  State<RequestRolePendingCard> createState() => _RequestRolePendingCardState();
}

class _RequestRolePendingCardState extends State<RequestRolePendingCard> {
  DashboardController controller = Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height:  200,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.arrPendingRoleList.length,
          itemBuilder: (context, index) {
            return requestCard(controller.arrPendingRoleList[index]);
          },
        ),
      ),
    );
  }

  Widget requestCard(Roles arrPendingRoleList) {
    double cardWidth = MediaQuery.of(context).size.width * 0.93;
    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        color: kCardBgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: Text(
                      'Hey ${arrPendingRoleList.employee?.user?.name ?? ''},',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: kWhiteColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.only(right: 20),
                child: Text(
                  overflow: TextOverflow.clip,
                  '${arrPendingRoleList.employee?.reportingTo?.name ?? ''} has invited you to join them on Workex app. Mark your attendance and track your payments as ${arrPendingRoleList.employee?.designation?.displayName ?? ''} at ${arrPendingRoleList.company?.popularName ?? ''}',
                  style: const TextStyle(
                    fontSize: 15,
                    color: kWhiteColor,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  acknowledgeButton('Reject', kWhiteColor, kTextBlackColor, () {
                    controller.acceptStaffInvitation(
                        employeeId: arrPendingRoleList.employee?.id ?? '',
                        isAccepted: false);
                  }),
                  const SizedBox(width: 10),
                  acknowledgeButton('Accept', kGreenColor, kWhiteColor, () {
                    controller.acceptStaffInvitation(
                        employeeId: arrPendingRoleList.employee?.id ?? '',
                        isAccepted: true);
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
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
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.06, // 6% of width
          vertical: MediaQuery.of(context).size.height * 0.012,
        ),
        child: Text(label, style: TextStyle(color: textColor)),
      ),
    );
  }
}
