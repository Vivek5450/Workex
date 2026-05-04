import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/pages/leave/cancel_leave_alert_box.dart';
import 'package:workex_jobs_flutter/pages/leave/leave_confirmation_box.dart';
import 'package:workex_jobs_flutter/pages/leave/my_leave_view.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/theme/navigator.dart';

class LeaveDetailView extends StatefulWidget {
  const LeaveDetailView({super.key});

  @override
  State<LeaveDetailView> createState() => _LeaveDetailViewState();
}

class _LeaveDetailViewState extends State<LeaveDetailView> {
  final LeaveController controller = Get.find<LeaveController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 0,
        backgroundColor: kBlue,
        leading: GestureDetector(
          onTap: (){
           controller.closeMyLeaveDetail();
          },
          child: const Icon(Icons.arrow_back,color: kWhiteColor
            ,),
        ),
        title:  Text(controller.leaveDetailTitle.value,style: const TextStyle(color: kWhiteColor),),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _customTile(
            leadingIcon: Icons.timer,
            title: controller.leaveDurationTitle.value,
            subtitle:  controller.halfDayDateCompare(
                controller. leaveListDetail!.fromDate, controller. leaveListDetail!.endDate),
              trailingWidget : _statusContainer()
          ),
          _customTile(
            leadingIcon: Icons.calendar_month_rounded,
            title: controller.leaveTypeTitle.value,
            subtitle: '${controller.leaveListDetail!.leaveShift == 'FULLDAY' ? controller.fullDayLabel.value : controller.halfDayLabel.value}${controller.leaveListDetail!.leaveConfig?.name != null ? ' | ${controller.leaveListDetail!.leaveConfig!.name}' : ''}',
          ),
          _customTile(
            leadingIcon: Icons.calendar_month_rounded,
            title: controller.leaveReasonNote.value,
            subtitle: '${controller.leaveListDetail!.description}',
          ),
          _customTile(
            leadingIcon: Icons.calendar_month_rounded,
            title: controller.appliedOnLabel.value,
            subtitle: DateTimeUtils().getFormattedDate(inputDate: controller.leaveListDetail!.createdAt) ?? "N/A",
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Align(
                alignment: Alignment.center,
                child: cancelButton(
                  controller.leaveListDetail!.id,
                  controller.leaveListDetail!.fromDate,
                  controller.leaveListDetail!.endDate
                )),
          )
        ],
      ),
    );
  }

  Widget _customTile({
    required IconData leadingIcon,
    required String title,
    required String subtitle,
    Widget? trailingWidget, // Nullable to handle optional trailing widgets
  }) {
    return ListTile(
      leading: Icon(leadingIcon, color: kGreyColor5),
      title: Row(
        children: [
          Expanded(child: Text(title,style: const TextStyle(fontSize: 12,color: kTextBlackColor,fontWeight: FontWeight.w200),)),
          const Spacer(),
          if (trailingWidget != null) trailingWidget,
        ],
      ),
      subtitle: Expanded(child: Text(subtitle,style: const TextStyle(fontSize: 16,color: Color(0xFF465477),fontWeight: FontWeight.bold))),
    );
  }

  Widget _statusContainer() {
    return Container(
     height: 20,
      width: 65,
      decoration: BoxDecoration(
        color:  (controller.leaveListDetail!.approvalStatus == 'APPROVED')
            ? kGreenColor
            : (controller.leaveListDetail!.approvalStatus == 'PENDING')
            ? kOrangeColor
            : kWarningColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(6),
          bottomRight: Radius.circular(6),
        ),
      ),
      child: Text(
        textAlign: TextAlign.center,
        controller.leaveListDetail!.approvalStatus == 'APPROVED'
            ? controller.approvedLabel.value
            : controller.leaveListDetail!.approvalStatus == 'PENDING'
            ? controller.pendingLabel.value
            : controller.rejectedLabel.value,
        style: const TextStyle(
          color: kWhiteColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  Widget cancelButton(String? id, String? fromDate, String? endDate){
    return SizedBox(
      height: 50,
      width: 340,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),side: const BorderSide(color: kRedCoral)
          ),
        ),
        onPressed: (){
          showCancelLeave(context,controller,id,fromDate,endDate, navigateOnConfirm: true,nextPageRoute:const MyLeave());
        },
        child:  Text(
          controller.cancelButtonLabel.value,
          style: const TextStyle(
            color: kRedCoral,
            fontSize: 15,
    fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }
}


