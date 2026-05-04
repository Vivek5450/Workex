import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/components/appbar_view.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/model/attendance_report/attendance_report_response_model.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/clock_in_out_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class AttendanceView extends StatefulWidget {
  const AttendanceView({super.key});

  @override
  State<AttendanceView> createState() => _AttendanceViewState();
}

@override
class _AttendanceViewState extends State<AttendanceView> {
  final DashboardController controller = Get.find<DashboardController>();

  final AttendanceController attendanceController =
      Get.put(AttendanceController());


  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);

  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        !attendanceController.isLoadingMore.value &&
        attendanceController.hasMoreData.value) {
      attendanceController.isLoadingMore.value = true;
      final nextPage = attendanceController.currentPage + 1;

      attendanceController.getAttendanceReport(page: nextPage).then((newData) {
        if (newData.isEmpty) {
          attendanceController.hasMoreData.value = false;
        }
        attendanceController.isLoadingMore.value = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppbarView(
        title: 'My Attendance',
      ),
      body: Obx(() => LoadingOverlay(
            showLoader: controller.showLoadingIndicator.value,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: 15, top: 8, right: 15, bottom: 8),
                  child: ClockInOutView(
                    onClockButtonTap: () {},
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 8),
                  child: monthYearSelector(context),
                ),
                Expanded(
                  child: Obx(() {
                    if (attendanceController.arrAttendanceList.isEmpty &&
                        !attendanceController.isLoadingMore.value) {
                      return Center(child: noDataFoundView());
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        await attendanceController.refreshAttendanceList(); // <- Your refresh logic here
                      },
                      child: ListView.builder(
                        controller: _scrollController,
                        itemCount: attendanceController.arrAttendanceList.length + 1,
                        itemBuilder: (context, index) {
                          if (index < attendanceController.arrAttendanceList.length) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: customTile(
                                attendanceController.arrAttendanceList[index],
                              ),
                            );
                          } else {
                            return Obx(
                                  () => attendanceController.isLoadingMore.value
                                  ? const Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                                  : const SizedBox.shrink(),
                            );
                          }
                        },
                      ),
                    );

                  }),
                ),
              ],
            ),
          )),
    );
  }

  Widget monthYearSelector(BuildContext context) {
    return Center(
      child: Obx(
        () => Container(
          height: 40,
          width: double.infinity,
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 5,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Left Arrow
              Container(
                height: 40,
                width: 30,
                decoration: const BoxDecoration(color: kOffWhiteColor),
                child: IconButton(
                  icon: const Icon(
                    Icons.chevron_left,
                    size: 18,
                  ),
                  onPressed: () {
                    attendanceController.decrementMonth();
                  },
                ),
              ),
              Center(
                child: GestureDetector(
                  onTap: () => attendanceController.pickMonthAndYear(context),
                  child: Text(
                    DateTimeUtils().getFormattedDate(
                          inputDate: attendanceController.selectedDate.value
                              .toString(),
                          pattern: 'MMMM, y',
                        ) ??
                        "N/A",
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: kBlue),
                  ),
                ),
              ),

              /// Right Arrow
              Container(
                height: 40,
                width: 30,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: kOffWhiteColor),
                child: IconButton(
                  icon: const Icon(
                    Icons.chevron_right,
                    size: 18,
                  ),
                  onPressed: attendanceController.incrementMonth,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget customTile(Data attendanceList) {
    return Card(
      color: kOffWhiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.only(top: 4, right: 8, left: 8, bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateTimeUtils().getFormattedDate(
                              inputDate: attendanceList.date,
                              pattern: 'E, dd MMMM') ??
                          '',
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    if (attendanceList.isPresent!)
                      Row(
                        children: [
                          Container(
                            height: 30,
                            width: 70,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: kGreenColor,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4))),
                            child: const Text(
                              "Present",
                              style:
                                  TextStyle(color: kWhiteColor, fontSize: 12),
                            ),
                          ),
                          viewRegularized(attendanceList)
                        ],
                      )
                    else if (attendanceList.isOffDay!)
                      Row(
                        children: [
                          Container(
                            height: 30,
                            width: 70,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: kOrangeColor,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4))),
                            child: const Text(
                              "Weekly Off",
                              style:
                                  TextStyle(color: kWhiteColor, fontSize: 12),
                            ),
                          ),
                          viewRegularized(attendanceList)
                        ],
                      )
                    else if (attendanceList.isLeave!)
                      Row(
                        children: [
                          Container(
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: kOrangeColor,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4))),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                              child: Text(
                                "${attendanceController.formatLeaveShift(attendanceList.leaveLedger!.leaveShift)} Leave (${attendanceController.capitalize(attendanceList.leaveLedger!.employeeLeaveType)})",
                                style: const TextStyle(
                                    color: kWhiteColor, fontSize: 12),
                              ),
                            ),
                          ),
                          viewRegularized(attendanceList)
                        ],
                      )
                    else
                      Row(
                        children: [
                          Container(
                            height: 30,
                            width: 70,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: kWarningColor,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4))),
                            child: const Text(
                              "Absent",
                              style:
                                  TextStyle(color: kWhiteColor, fontSize: 12),
                            ),
                          ),
                          viewRegularized(attendanceList)
                        ],
                      )
                  ],
                ),
                const Spacer(),
                PopupMenuButton<String>(
                    offset: const Offset(0, 40),
                    color: kWhiteColor,
                    itemBuilder: (BuildContext context) => [
                          PopupMenuItem(
                              onTap: () {
                                attendanceController
                                    .redirectToAdjustTimeView(attendanceList);
                              },
                              height: 30,
                              value: 'adjust_clock',
                              child: attendanceList.regularisationRaised!
                                  ? const Text('Edit Clock-Time')
                                  : const Text('Adjust Clock-Time')),
                        ],
                    icon: attendanceList.isOffDay!
                        ? const SizedBox.shrink()
                        : Icon(
                            Icons.more_vert,
                            size: 18,
                            color: kGreyColor5,
                          )),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            ListTile(
              onTap: () {
                attendanceController.redirectToAttendanceDetail(attendanceList);
              },
              tileColor: kWhiteColor,
              contentPadding: const EdgeInsets.only(right: 10, left: 10),
              title: Column(
                children: [
                  _buildPunchRow(
                    Icons.call_received,
                    kGreenColor5,
                    (attendanceList.attendanceLedgerDetail?.isNotEmpty ??
                                false) &&
                            attendanceList
                                    .attendanceLedgerDetail![0].actionTime !=
                                null
                        ? Utils().convertGmtToIst(attendanceList
                                .attendanceLedgerDetail![0].actionTime!) ??
                            ''
                        : '_:__(not punched)',
                    attendanceList.attendanceLedgerDetail?.isNotEmpty == true
                        ? (attendanceList
                                .attendanceLedgerDetail![0].address?.locality ??
                            "Not Punched")
                        : "Not Punched",
                  ),
                  _buildPunchRow(
                    Icons.call_made_outlined,
                    kWarningColor,
                    (attendanceList.attendanceLedgerDetail != null &&
                            attendanceList.attendanceLedgerDetail!.length > 1 &&
                            attendanceList
                                    .attendanceLedgerDetail![1].actionTime !=
                                null)
                        ? Utils().convertGmtToIst(attendanceList
                                .attendanceLedgerDetail![1].actionTime!) ??
                            ''
                        : '_:__(not punched)',
                    (attendanceList.attendanceLedgerDetail != null &&
                            attendanceList.attendanceLedgerDetail!.length > 1)
                        ? (attendanceList
                                .attendanceLedgerDetail![1].address?.locality ??
                            "Not Punched")
                        : "Not Punched",
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPunchRow(
      IconData icon, Color iconColor, String text, String location) {
    return Row(
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(fontSize: 11, color: kGreyColor5),
        ),
        const Spacer(),
        Icon(Icons.location_on_outlined, size: 14, color: kGreyColor5),
        const SizedBox(width: 4),
        Text(
          location,
          style: TextStyle(fontSize: 11, color: kGreyColor5),
        )
      ],
    );
  }

  Widget viewRegularized(Data attendanceList) {
    return Row(
      children: [
        if (attendanceList.regularizedAttendance != null &&
            attendanceList.regularizedAttendance == true)
          const Row(
            children: [
              SizedBox(width: 10),
              Icon(Icons.check_circle, size: 18, color: kGreenColor),
              SizedBox(width: 5),
              Text(
                'Adjustment Approved',
                style: TextStyle(fontSize: 10, color: kGreenColor),
              ),
            ],
          )
        else if (attendanceList.regularizedAttendance != null &&
            attendanceList.regularizedAttendance == false)
          const Row(
            children: [
              SizedBox(width: 10),
              Icon(Icons.info_outline, size: 18, color: kWarningColor),
              SizedBox(width: 5),
              Text(
                'Adjustment Rejected',
                style: TextStyle(fontSize: 10, color: kWarningColor),
              ),
            ],
          )
        else if (attendanceList.regularisationRaised == true)
          const Row(
            children: [
              SizedBox(width: 10),
              Icon(Icons.access_time, size: 18, color: kOrangeColor),
              SizedBox(width: 5),
              Text(
                'Adjustment Requested',
                style: TextStyle(fontSize: 10, color: kOrangeColor),
              ),
            ],
          )
      ],
    );
  }

  Widget noDataFoundView() {
    return Column(
      children: [
        SizedBox(
          child: SvgPicture.asset(
            Assets.isErrorEmptyBox,
            height: 120,
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Text(
            'This staff\'s attendance will be generated from ${attendanceController.getFormattedLastDayOfMonth()} as Specified by you while adding them!',
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(2))),
                minimumSize: Size.zero,
                backgroundColor: kBlueColor),
            onPressed: () {
              attendanceController.getAttendanceReport(page: attendanceController.currentPage);
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'RETRY',
                style: TextStyle(color: kWhiteColor),
              ),
            ))
      ],
    );
  }
}
