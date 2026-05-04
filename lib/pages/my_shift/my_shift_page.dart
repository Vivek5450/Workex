import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/my_shift_controller.dart';
import 'package:workex_jobs_flutter/model/my_shift/my_shift_detail_response_model.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class MyShiftPage extends StatefulWidget {
  const MyShiftPage({super.key});

  @override
  State<MyShiftPage> createState() => _MyShiftPageState();
}

final MyShiftController myShiftController = Get.put(MyShiftController());

class _MyShiftPageState extends State<MyShiftPage> {
  @override
  void initState() {
    // TODO: implement initState
    myShiftController.getShiftDetail();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 0,
        title: const AppRegularTextView(
          text: 'My Shifts',
          textColor: kTextBlackColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        leading:  IconButton(onPressed: (){
          Get.back();
        },
            icon: const Icon(Icons.arrow_back)),

      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 13),
              child: AppRegularTextView(
                text: 'Current Shift',
                textAlign: TextAlign.start,
                textColor: kTextBlackColor,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Obx(() => Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: myShiftController.arrShiftDetails.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child:
                            shiftCard(myShiftController.arrShiftDetails[index]),
                      );
                    },
                  ),
                ))
          ],
        ),
      ),
    );
  }

  Widget shiftCard(Data arrShiftDetail) {
    return Card(
      elevation: 0,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.only(
              topStart: Radius.circular(4),
              bottomStart: Radius.circular(4),
              topEnd: Radius.circular(4),
              bottomEnd: Radius.circular(4))),
      color: kShiftBgCardColor, // Example lightGray replacement
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 6,
              decoration: const BoxDecoration(
                  color: kBlue,
                  borderRadius: BorderRadiusDirectional.only(
                      topStart: Radius.circular(4),
                      bottomStart: Radius.circular(4))),
              // Example kBlue replacement
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical:15 ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('${arrShiftDetail.shift!.name}',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(
                          width: 10,
                        ),
                        Container(
                          decoration: const BoxDecoration(color: kCodeBgColor),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 1.5),
                            child: Text(
                              '${arrShiftDetail.shift!.shiftCode}',
                              style: const TextStyle(
                                  color: kBlueColor, fontSize: 10),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        AppRegularTextView(
                            text:
                                'Timing: ${Utils().convertGmtToIst("${arrShiftDetail.shift!.startTime}")} - ${Utils().convertGmtToIst("${arrShiftDetail.shift!.endTime}")} (${DateTimeUtils().getHoursAndMinutesFromMinutes(arrShiftDetail.shift!.totalShiftDuration)})',
                        fontSize: 12,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8,),
                    AppRegularTextView(
                        text:
                            'Active from ${DateTimeUtils().getFormattedDate(inputDate: arrShiftDetail.effectiveFromDate, pattern: 'dd MMM, yyyy')} ${DateTimeUtils().getWeekday(arrShiftDetail.effectiveFromDate)}',
                      fontSize: 13,
                      textColor: kGreyColor7,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
