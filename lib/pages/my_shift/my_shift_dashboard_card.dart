import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/components/bottom_sheet_progress_indicator.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/pages/leave/my_leave_view.dart';
import 'package:workex_jobs_flutter/pages/my_shift/my_shift_page.dart';
import 'package:workex_jobs_flutter/pages/new_staff_request_page_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/theme/navigator.dart';

import '../../utils/constant/app_constant.dart';

class MyShiftDashboardCard extends StatefulWidget {
  const MyShiftDashboardCard({super.key});

  @override
  State<MyShiftDashboardCard> createState() => _MyShiftDashboardCardState();
}

class _MyShiftDashboardCardState extends State<MyShiftDashboardCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [shiftCard()],
    );
  }

  Widget shiftCard() {
    return Container(
      decoration: BoxDecoration(
        color: kBgCardColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: ListTile(
        onTap: () async {
          Get.to(() => const MyShiftPage());
        },
        leading: SvgPicture.asset(
      Assets.isShift,
         height: 35,
        ),
        title: const AppRegularTextView(
          text: 'My Shift',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          textColor: kTextBlackColor,
        ),
        subtitle: const AppRegularTextView(
            text: 'View your current and coming shifts...',
            textColor: bluishGray),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          size: 15,
          color: kGreyColor5,
        ),
      ),
    );
  }
}
