import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/model/company_details/market_palace_company_details_response_model.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_view/profile.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/theme/navigator.dart';
import 'package:workex_jobs_flutter/utils/theme/text_style.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});


  @override
  _CustomAppBarState createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

final DashboardController controller = Get.find<DashboardController>();
class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return
       AppBar(
          centerTitle: false,
          automaticallyImplyLeading: false,
          backgroundColor: kBlueColor,
          title: GestureDetector(
            onTap: () async {
              controller
                  .fetchMarketPlaceCompanyDetails(
                employmentStaus: AppConstant.empStatusActive,
                hrmsRole: AppConstant.hrmsRole,
              )
                  .then(
                (value) {
                  if (mounted) {
                    if (controller.arrRoleList.isNotEmpty) {
                      showRoleBottomSheet(context, controller);
                    } else {
                      Utils.showToastMessage(message: 'No other profile found!');
                    }
                  }
                }
                  );
              // await widget.controller.fetchMarketPlaceCompanyDetails(context);
            },
            child: buildAppbarLeadingView(),
          ),
          actions: [
            circleAvatar(controller),
          ],
      );
  }

  Widget circleAvatar(DashboardController controller) {
    return Obx(() => Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: GestureDetector(
            onTap: () {
              Get.to(()=>const Profile(),preventDuplicates: false);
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

  Widget buildAppbarLeadingView() {
    return Obx(
        ()=> Container(
        margin: const EdgeInsets.only(top: 3, bottom: 4),
        decoration: BoxDecoration(
            border: Border.all(color: kWhiteColor),
            borderRadius: BorderRadius.circular(6)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Image.asset(
                Assets.icCompanyProfileIconIcon,
                color: kWhiteColor,
                height: 35,
                width: 20,
              ),
            ),
            buildSizedBox(),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppRegularTextView(
                  text:controller.selectedCompanyName.value,
                    textColor:  kWhiteColor,
                    fontSize: 14,
                ),
                AppRegularTextView(
                  text:controller.selectedRoleName.value,
                    fontSize: 12,
                    textColor: kWhiteColor,
                ),
              ],
            ),
            buildSizedBox(),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: kWhiteColor,
            ),
          ],
        ),
      ),
    );
  }

  void showRoleBottomSheet(
    BuildContext context,
    DashboardController controller,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Obx(() {
          if (controller.arrRoleList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.only(
                right: 12, left: 8, bottom: 12.0, top: 12),
            child: SingleChildScrollView(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(controller.arrRoleList.length, (index) {
                    final Roles role = controller.arrRoleList[index];
                    final currentRole = role.role;
                    return GestureDetector(
                      onTap: () {
                        Get.back();
                        controller.switchCurrentUser(
                          context: context,
                          role: role,
                        );
                      },
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Radio<int>(
                                value: index,
                                groupValue: controller.roleSelectedIndex.value,
                                onChanged: (int? value) async {
                                  controller.roleSelectedIndex.value = value!;
                                  Get.back();
                                  controller.switchCurrentUser(
                                    context: context,
                                    role: role,
                                  );
                                },
                                fillColor: MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                                    if (states.contains(MaterialState.selected)) {
                                      return kBlueColor;
                                    }
                                    return Colors.grey;
                                  },
                                ),
                              ),
                              AppRegularTextView(
                                text:role.company?.popularName ?? '',
                                  fontWeight: FontWeight.w600, textColor: kTextBlackColor, fontSize: 16,maxLine: 1,
                              ),
                              const Spacer(),
                             Expanded(
                                  flex: 3,
                                  child: Container(
                                    color: (currentRole == 'BUSINESS_OWNER')
                                        ? Colors.green
                                        :(currentRole == 'BUSINESS_MANAGER')?
                                         Colors.orange
                                        : Colors.amber,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 3),
                                      child:
                                          Text(
                                        textAlign: TextAlign.center,
                                        controller.getBusinessRoleText(currentRole!,isLabel: true),
                                        style: kMedium1BlackTextStyle(fontSize: 12),
                                      ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                              padding: const EdgeInsets.only(left: 35),
                              child: Text(
                                 controller.getBusinessRoleText(currentRole!),
                                style: kMedium1BlackTextStyle(color: kGreyColor5, fontSize: 14),
                              ),
                            ),
                          const Divider(),
                        ],
                      ),
                    );
                  })),
            ),
          );
        });
      },
    );
  }

  SizedBox buildSizedBox() {
    return const SizedBox(width: 8);
  }
}
