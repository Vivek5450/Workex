// import 'package:flutter/material.dart';
// import 'package:workex_jobs_flutter/controller/regularised_attendance_detail_controller.dart';
// import 'package:get/get.dart';
// import 'package:workex_jobs_flutter/utils/colors/colors.dart';
//
//
// class CurrentAttendanceDetailView extends StatefulWidget {
//   const CurrentAttendanceDetailView(String id, {super.key});
//
//   @override
//   State<CurrentAttendanceDetailView> createState() => _CurrentAttendanceDetailViewState();
// }
// final RegularisedAttendanceDetailController controller =
// Get.put(RegularisedAttendanceDetailController());
// class _CurrentAttendanceDetailViewState extends State<CurrentAttendanceDetailView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: kWhiteColor,
//         leading: IconButton(
//             onPressed: controller.closeAttendanceDetailView,
//             icon: const Icon(Icons.arrow_back)),
//         titleSpacing: 0,
//         title: const Text('Attendance'),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(
//               height: 5,
//             ),
//             attendanceRejectedBox(),
//             const SizedBox(
//               height: 5,
//             ),
//             attendanceDetailCard(),
//             Expanded(
//               child: ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: 2,
//                 itemBuilder: (context, index) {
//                   final isInPunch = index == 0;
//                   final attendanceDetailList =
//                       controller.arrRegularisedAttendanceList.length;
//
//                   final hasData = attendanceDetailList.length > index;
//                   final actionTime =
//                   hasData ? attendanceDetailList[index].actionTime : null;
//                   final addressLocality = hasData
//                       ? attendanceDetailList[index].address?.locality
//                       : null;
//
//                   return Column(
//                     children: [
//                       buildPunchedBox(
//                         isInPunch
//                             ? Icons.call_received
//                             : Icons.call_made_outlined,
//                         isInPunch ? 'IN' : 'OUT',
//                         isInPunch ? kGreenColor1 : kTimePickerColor,
//                         isInPunch ? kGreenColor : kWarningColor,
//                         isInPunch ? 12.0 : 13.0,
//                         isInPunch ? 15.0 : 21.0,
//                         isInPunch ? kGreenColor : kWarningColor,
//                         actionTime != null
//                             ? (Utils().convertGmtToIst(actionTime) ?? '')
//                             : '  :   (not punched)',
//                         addressLocality ?? "(Not Punched)",
//                         isInPunch
//                             ? controller.inPunchDistanceErrorMessage
//                             : controller.outPunchDistanceErrorMessage,
//                         index,
//                         (index >= 0 && index < attendanceDetailList.length)
//                             ? (attendanceDetailList[index]
//                             .faceUrls
//                             ?.thumbnailImageUrl ??
//                             '')
//                             : '',
//                       ),
//                       const SizedBox(height: 10),
//                     ],
//                   );
//                 },
//               ),
//             ),
//             const Spacer(),
//             editButton()
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildPunchedBox(
//       IconData? icon,
//       String title,
//       Color color,
//       Color iconColor,
//       double height,
//       double width,
//       Color fontColor,
//       String time,
//       String location,
//       String distanceErrorMessage,
//       int index,
//       String imageUrl) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 10, right: 10),
//       child: SizedBox(
//         child: Card(
//           color: kGreyColor1,
//           shape: const RoundedRectangleBorder(
//               borderRadius: BorderRadius.all(Radius.circular(0))),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             child: Column(
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(left: 4),
//                       child: (controller.arrRegularisedAttendanceList[index].attendanceLedger?.id?.isNotEmpty ==
//                           true &&
//                           index >= 0 &&
//                           index <
//                               controller.arrRegularisedAttendanceList.length &&
//                           controller.arrRegularisedAttendanceList[].attendanceLedger.
//                               .faceUrls
//                               ?.thumbnailImageUrl
//                               ?.isNotEmpty ==
//                               true)
//                           ? Padding(
//                         padding:
//                         const EdgeInsets.symmetric(horizontal: 8),
//                         child: Container(
//                           width: 50,
//                           // Set the width of the container
//                           height: 50,
//                           // Set the height of the container (same as width to make it square)
//                           decoration: const BoxDecoration(
//                             shape: BoxShape
//                                 .rectangle, // Optional, but makes it clear you're using a square
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.zero,
//                             // No rounding, square shape
//                             child: Image.network(
//                               controller
//                                   .selectedItem!
//                                   .attendanceLedgerDetail![index]
//                                   .faceUrls!
//                                   .thumbnailImageUrl!,
//                               fit: BoxFit
//                                   .cover, // Ensures the image covers the entire square area
//                             ),
//                           ),
//                         ),
//                       )
//                           : Image.asset(
//                         Assets.isPerson,
//                         color: kGreyColor3,
//                         height: 60,
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Icon(icon, color: iconColor, size: 12),
//                               const SizedBox(width: 5),
//                               Text(time,
//                                   style: TextStyle(
//                                       fontSize: 10, color: kBlueGreyColor3)),
//                               const SizedBox(width: 10),
//                               Padding(
//                                 padding: const EdgeInsets.only(top: 5),
//                                 child: Container(
//                                   height: height,
//                                   width: width,
//                                   color: color,
//                                   alignment: Alignment.center,
//                                   child: Text(
//                                     title,
//                                     textAlign: TextAlign.center,
//                                     style: TextStyle(
//                                         fontSize: 8, color: fontColor),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(
//                                 width: 10,
//                               ),
//                               controller.selectedItem?.isPresent == true
//                                   ? verificationStatusBox(index)
//                                   : const SizedBox.shrink()
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Icon(Icons.location_on_outlined,
//                                   size: 13, color: kBlueGreyColor3),
//                               const SizedBox(width: 5),
//                               Text(location,
//                                   style: TextStyle(
//                                       fontSize: 11, color: kBlueGreyColor3)),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 controller.selectedItem!.isVerified == true
//                     ? attendanceDistanceBox(distanceErrorMessage)
//                     : verificationStatusBar(index)
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
