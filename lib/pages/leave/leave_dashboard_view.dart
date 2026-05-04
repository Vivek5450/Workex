import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/components/bottom_sheet_progress_indicator.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/pages/attendance_marking_photo/clock_in/ristricted_location_alert_box.dart';
import 'package:workex_jobs_flutter/pages/leave/my_leave_view.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/theme/navigator.dart';

import '../../utils/constant/app_constant.dart';

class MyLeaveView extends StatefulWidget {
  const MyLeaveView({super.key});

  @override
  State<MyLeaveView> createState() => _MyLeaveViewState();
}

class _MyLeaveViewState extends State<MyLeaveView> {
  final LeaveController controller = Get.put(LeaveController());
  final DashboardController dashboardController =Get.find<DashboardController>();

  @override
  Widget build(BuildContext context) {
    return
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            leaveCard()
          ],
        );
  }

  Widget leaveCard(){
    return Container(
      decoration: BoxDecoration(
        color: kBgCardColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: ListTile(
       onTap: () async {
       controller.redirectToMyLeave();

       },
        leading: const Icon(Icons.calendar_month_rounded,size: 30,),
        title:   Obx(()=> AppRegularTextView(text:dashboardController.myLeaveTitle.value,fontSize: 18,fontWeight:FontWeight.bold,textColor: kTextBlackColor,)),
        subtitle:  const AppRegularTextView(text:'Apply for leave and leave history...',textColor: bluishGray ),
        trailing:  Icon(Icons.arrow_forward_ios_rounded,size: 15,color: kGreyColor5,),
      ),
    );


  }
}
