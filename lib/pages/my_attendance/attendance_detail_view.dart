import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workex_jobs_flutter/controller/attendance_controller.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class AttendanceDetailView extends StatefulWidget {
  const AttendanceDetailView({super.key});

  @override
  State<AttendanceDetailView> createState() => _AttendanceDetailViewState();
}

class _AttendanceDetailViewState extends State<AttendanceDetailView> {

  final AttendanceController attendanceController =
      Get.find<AttendanceController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: kWhiteColor,
        leading: IconButton(
            onPressed: attendanceController.closeAttendanceDetailView,
            icon: const Icon(Icons.arrow_back)),
        titleSpacing: 0,
        title:  Text(LocalizationService.strings.label_attendance),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 5,
            ),
            attendanceRejectedBox(),
            const SizedBox(
              height: 5,
            ),
            attendanceDetailCard(),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (context, index) {
                final isInPunch = index == 0;
                final attendanceDetailList = attendanceController.selectedItem?.attendanceLedgerDetail ?? [];

                final hasData = attendanceDetailList.length > index;
                final actionTime = hasData ? attendanceDetailList[index].actionTime : null;
                final addressLocality = hasData ? attendanceDetailList[index].address?.locality : null;
                final distanceErrorMessage = isInPunch
                    ? attendanceController.inPunchDistanceErrorMessage
                    : attendanceController.outPunchDistanceErrorMessage;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: buildPunchedBox(
                    isInPunch
                        ? Icons.call_received
                        : Icons.call_made_outlined,
                    isInPunch ? 'IN' : 'OUT',
                    isInPunch ? kGreenColor1 : kTimePickerColor,
                    isInPunch ? kGreenColor : kWarningColor,
                    isInPunch ? 12.0 : 13.0,
                    isInPunch ? 15.0 : 21.0,
                    isInPunch ? kGreenColor : kWarningColor,
                    actionTime != null
                        ? (Utils().convertGmtToIst(actionTime) ?? '')
                        : '  :   (not punched)',
                    addressLocality ?? "(Not Punched)",
                    distanceErrorMessage,
                    index,
                    (index >= 0 && index < attendanceDetailList.length)
                        ? (attendanceDetailList[index].faceUrls?.thumbnailImageUrl ?? '')
                        : '',
                  ),
                );
              },
            ),
            const Spacer(),
            editButton()
          ],
        ),
      ),
    );
  }

  Widget verificationStatusBox(int index) {
    final attendanceDetailList =
        attendanceController.selectedItem?.attendanceLedgerDetail ?? [];

    // Safe fetch
    if (index >= attendanceDetailList.length) {
      return const SizedBox.shrink();
    }

    final verificationStatus = attendanceDetailList[index].verificationStatus;

    if (verificationStatus == null || verificationStatus.isEmpty) {
      return const SizedBox.shrink();
    }

    if (verificationStatus != 'REJECTED' && verificationStatus != 'PENDING') {
      return Container(
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: kGreenColor,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 7),
          child: Text(
            "Approved",
            style: TextStyle(color: kWhiteColor, fontSize: 10),
          ),
        ),
      );
    } else {
      return Container(
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: kOrangeColor,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 7),
          child: Text(
            "Under verification",
            style: TextStyle(color: kWhiteColor, fontSize: 10),
          ),
        ),
      );
    }
  }

  Widget verificationStatusBar(int index) {
    final attendanceDetailList =
        attendanceController.selectedItem?.attendanceLedgerDetail ?? [];
    final verificationStatus = index < attendanceDetailList.length
        ? attendanceDetailList[index].verificationStatus
        : null;

    if (verificationStatus != null &&
        verificationStatus.isNotEmpty &&
        verificationStatus == 'REJECTED') {
      return Container(
        width: 345,
        decoration: const BoxDecoration(
          color: kWhiteColor,
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            '* Face not matched',
            style: TextStyle(color: kRedCoral, fontSize: 14),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget attendanceDetailCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Card(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4))),
        color: kWhiteColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              const SizedBox(height: 10,),
              Row(
                children: [
                  Text(
                    ' ${DateTimeUtils().getFormattedDate(
                      inputDate: attendanceController.selectedItem?.date,
                    )} | ${Utils().convertGmtToIst(attendanceController.selectedItem!.configuredInTime ?? '')} - ${Utils().convertGmtToIst(attendanceController.selectedItem!.configuredOutTime ?? '')}',
                    style: const TextStyle(fontSize: 10),
                  ),
                  const Spacer(),
                  attendanceBox()
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  if (attendanceController.selectedItem?.regularizedAttendance != null &&
                      attendanceController.selectedItem?.regularizedAttendance == true)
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
                  else if (attendanceController.selectedItem?.regularizedAttendance !=
                          null &&
                      attendanceController.selectedItem?.regularizedAttendance == false)
                    const Row(
                      children: [
                        SizedBox(width: 10),
                        Icon(Icons.info_outline,
                            size: 18, color: kWarningColor),
                        SizedBox(width: 5),
                        Text(
                          'Adjustment Rejected',
                          style: TextStyle(fontSize: 10, color: kWarningColor),
                        ),
                      ],
                    )
                  else if (attendanceController.selectedItem?.regularisationRaised ==
                      true)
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
                  else
                    const SizedBox.shrink()
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildDurationBox('Work Duration', attendanceController.selectedItem!.workingHoursCompleted == null ? '' : '${attendanceController.selectedItem!.workingHoursCompleted.toString()} Mins'),
                  const SizedBox(
                  ),
                  buildDurationBox('Late Entry', '--'),
                  const SizedBox(
                  ),
                  buildDurationBox('Early Exit', attendanceController.selectedItem!.earlyExitDuration?.toString().isNotEmpty == true
                      ? DateTimeUtils().getHoursAndMinutesFromMinutes(attendanceController.selectedItem!.earlyExitDuration)
                      : '--' ),
                  const SizedBox(
                  ),
                  buildDurationBox('Overtime', '--'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget attendanceBox() {
    if (attendanceController.selectedItem != null && attendanceController.selectedItem!.isPresent == true) {
      return Container(
        height: 30,
        width: 70,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: kGreenColor,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: const Text(
          "Present",
          style: TextStyle(color: kWhiteColor, fontSize: 12),
        ),
      );
    } else if (attendanceController.selectedItem != null && attendanceController.selectedItem!.isOffDay == true) {
      return Column(
        children: [
          Container(
            height: 30,
            width: 70,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kWhiteColor,
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              border: Border.all(color: kTextBlackColor),
            ),
            child: const Text(
              "Present",
              style: TextStyle(color: kTextBlackColor, fontSize: 12),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Container(
            height: 30,
            width: 70,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: kOrangeColor,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            child: const Text(
              "Weekly Off",
              style: TextStyle(color: kWhiteColor, fontSize: 12),
            ),
          ),
        ],
      );
    } else {
      return Container(
        height: 30,
        width: 70,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: kWarningColor,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: const Text(
          "Absent",
          style: TextStyle(color: kWhiteColor, fontSize: 12),
        ),
      );
    }
  }

  Widget buildDurationBox(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        height: 60,
        width:80,
        decoration: BoxDecoration(
            color: kContainerColor, borderRadius: BorderRadius.circular(4)),
        child: Padding(
          padding: const EdgeInsets.only(left: 8, top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
              Text(
                subtitle,
                style:
                    const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPunchedBox(
      IconData? icon,
      String title,
      Color color,
      Color iconColor,
      double height,
      double width,
      Color fontColor,
      String time,
      String location,
      String distanceErrorMessage,
      int index,
      String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: SizedBox(
        child: Card(
          color: kGreyColor1,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(0))),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: (attendanceController.selectedItem?.attendanceLedgerDetail
                          ?.isNotEmpty ==
                          true &&
                          index >= 0 &&
                          index <
                              attendanceController.selectedItem!
                                  .attendanceLedgerDetail!.length &&
                          attendanceController
                              .selectedItem!
                              .attendanceLedgerDetail![index]
                              .faceUrls
                              ?.thumbnailImageUrl
                              ?.isNotEmpty ==
                              true)
                          ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            shape: BoxShape.rectangle,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.zero,
                            child: Image.network(
                              attendanceController
                                  .selectedItem!
                                  .attendanceLedgerDetail![index]
                                  .faceUrls!
                                  .thumbnailImageUrl!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      )
                          : Image.asset(
                        Assets.isPerson,
                        color: kGreyColor3,
                        height: 60,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(icon, color: iconColor, size: 12),
                              const SizedBox(width: 5),
                              Text(time,
                                  style: TextStyle(
                                      fontSize: 10, color: kBlueGreyColor3)),
                              const SizedBox(width: 10),
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Container(
                                  height: height,
                                  width: width,
                                  color: color,
                                  alignment: Alignment.center,
                                  child: Text(
                                    title,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 8, color: fontColor),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              attendanceController.selectedItem?.isPresent == true
                                  ? verificationStatusBox(index)
                                  : const SizedBox.shrink()
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined,
                                  size: 13, color: kBlueGreyColor3),
                              const SizedBox(width: 5),
                              Text(location,
                                  style: TextStyle(
                                      fontSize: 12, color: kBlueGreyColor3)),
                              const SizedBox(width: 5,),
                              (attendanceController.selectedItem?.attendanceLedgerDetail != null &&
                                  index < attendanceController.selectedItem!.attendanceLedgerDetail!.length &&
                                  attendanceController.selectedItem!.attendanceLedgerDetail![index].lon != 0.0 &&
                                  attendanceController.selectedItem!.attendanceLedgerDetail![index].lat != 0.0) ?
                              GestureDetector(
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'View on map',
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                          decorationColor: kBlueColor,
                                          decorationThickness: 0.2,
                                          fontSize: 12,
                                          color: kBlueColor,
                                          ),
                                    ),
                                    SizedBox(width: 2),
                                    Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 13,
                                      color: kBlueColor,
                                      weight: 700,
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  double latitude =
                                      attendanceController.selectedItem?.attendanceLedgerDetail?[index].lat ?? 0.0;
                                  double longitude =
                                      attendanceController.selectedItem?.attendanceLedgerDetail?[index].lon ?? 0.0;

                                  final Uri googleMapUrl = Uri.parse(
                                    'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
                                  );

                                  if (await canLaunchUrl(googleMapUrl)) {
                                    await launchUrl(googleMapUrl,
                                        mode: LaunchMode.externalApplication);
                                  } else {
                                    throw 'Could not launch Google Maps';
                                  }
                                },
                              ):const SizedBox.shrink()
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Add the attendanceDistanceBox inside the buildPunchedBox
                (attendanceController.selectedItem?.attendanceLedgerDetail != null &&
                    index < attendanceController.selectedItem!.attendanceLedgerDetail!.length &&
                    attendanceController.selectedItem!.attendanceLedgerDetail![index].distanceMeters != 0.0)
                    ? attendanceDistanceBox(distanceErrorMessage)
                    : const SizedBox.shrink(),

                // Add the verificationStatusBar widget conditionally
                attendanceController.selectedItem?.isVerified == false
                    ? verificationStatusBar(index)
                    : const SizedBox.shrink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget editButton() {
    if (attendanceController.selectedItem!.isOffDay!) {
      return const SizedBox.shrink();
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SizedBox(
          height: 45,
          width: MediaQuery.of(context).size.width,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  (attendanceController.selectedItem!.regularizedAttendance != null &&
                          (attendanceController.selectedItem!.regularizedAttendance ==
                                  true ||
                              attendanceController.selectedItem!.regularizedAttendance ==
                                  false))
                      ? kGreyColor4
                      : kGreenColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () {
              attendanceController
                  .redirectToAdjustTimeView(attendanceController.selectedItem!);
            },
            child: const Text(
              'ADJUST CLOCK-TIME',
              style: TextStyle(
                color: kWhiteColor,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }
  }

  Widget attendanceDistanceBox(String distanceErrorMessage) {
    if (distanceErrorMessage.isNotEmpty) {
      return Container(
        width: 345,
        margin: const EdgeInsets.only(top:  10),
        decoration: const BoxDecoration(
          color: kWhiteColor,
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          distanceErrorMessage,
          style: const TextStyle(color: kRedCoral, fontSize: 14),
          textAlign: TextAlign.start, // Ensures the text starts from the left
        ),
      );
    }
    return const SizedBox.shrink(); // Shrink when there's no message
  }



  Widget attendanceRejectedBox() {
    if (attendanceController.selectedItem?.regularizedAttendance != null &&
        attendanceController.selectedItem?.regularizedAttendance == false) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Container(
          height: 30,
          decoration: const BoxDecoration(
            color: kRedCoral,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.close,
                    size: 15,
                    color: kWhiteColor,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  const Text(
                    'Your adjustment requested was rejected',
                    style: TextStyle(fontSize: 11, color: kWhiteColor),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Container(
                    height: 20,
                    width: 80,
                    decoration: const BoxDecoration(
                      color: kWhiteColor,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Know more',
                          style: TextStyle(
                              color: kBlue,
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          width: 3,
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: kBlue,
                          size: 10,
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}
