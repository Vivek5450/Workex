import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/salary_controller.dart';
import 'package:workex_jobs_flutter/model/salary/salary_history_detail_response_model.dart'
    as detail;
import 'package:workex_jobs_flutter/model/salary/salary_history_response_model.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class SalaryHistory extends StatefulWidget {
  const SalaryHistory({super.key});

  @override
  State<SalaryHistory> createState() => _SalaryHistoryState();
}

final SalaryController salaryController = Get.put(SalaryController());

class _SalaryHistoryState extends State<SalaryHistory> {
  @override
  void initState() {
    // TODO: implement initState
    salaryController.getSalaryHistory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => LoadingOverlay(
        showLoader: salaryController.showLoadingIndicator.value,
        child: Scaffold(
          backgroundColor: kWhiteColor,
          appBar: AppBar(
            backgroundColor: kBlue,
            centerTitle: false,
            titleSpacing: 0,
            leading: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: kWhiteColor,
                )),
            title: const AppRegularTextView(
              text: 'Salary History',
              textColor: kWhiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                salaryController.arrSalaryHistory.isNotEmpty
                    ? Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(0),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: salaryController.arrSalaryHistory.length,
                    itemBuilder: (context, index) {
                      var salaryHistory = salaryController.arrSalaryHistory[index];
                      return salaryCard(salaryHistory);
                    },
                  ),
                )
                    : const Center(
                      child: AppRegularTextView(

                      text: 'No Salary revised data found'),
                    )
              ],
            ),
          ),
        ),
      ),
    );

  }

  Widget salaryCard(Data salaryHistory) {
    if (salaryHistory == null) {
      return const SizedBox.shrink(); // Or return an empty container
    }
    return GestureDetector(
      onTap:() {
        viewSalaryDetails();
        salaryController.getSalaryHistoryDetail();
      } ,
      child: Card(
        color: kWhiteColor,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4))),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(4)),
                color: kGreyColor3,
              ),
              width: double.infinity,
              child: Row(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: AppRegularTextView(
                      text:
                          'Salary Revised on ${DateTimeUtils().getFormattedDate(inputDate: salaryHistory.revisedOn, pattern: 'd MMM,yyyy')}',
                      textColor: kTextBlackColor,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppRegularTextView(text: 'CTC'),
                      const SizedBox(
                        height: 10,
                      ),
                      AppRegularTextView(
                        text: '₹${salaryHistory.WXC}',
                        textColor: kBlueIndigoColor7,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppRegularTextView(text: 'In-Hand'),
                      const SizedBox(
                        height: 10,
                      ),
                      AppRegularTextView(
                        text: '₹${salaryHistory.WXI}',
                        textColor: kBlueIndigoColor7,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  const Spacer(),
                  salaryDetails()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget salaryDetails() {
    return ElevatedButton(
      onPressed: (){
        viewSalaryDetails();
        salaryController.getSalaryHistoryDetail();
      },
        style: ElevatedButton.styleFrom(
          backgroundColor: kWhiteColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              side: BorderSide(width: 1, color: kGreyColor3)),
          visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
          padding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        child: const AppRegularTextView(
          text: 'View Details',
          fontSize: 12,
        ));
  }

  void viewSalaryDetails() {
    Get.bottomSheet(
      Container(
          padding: const EdgeInsets.all(14.0),
          height: 600,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Obx(
            ()=> LoadingOverlay(
              showLoader: salaryController.showLoadingIndicator.value,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.close,
                              size: 30,
                            )),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        color: bluishGray,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        child: Row(
                          children: [
                            AppRegularTextView(
                              text: 'Components',
                              textColor: kWhiteColor,
                            ),
                            Spacer(),
                            AppRegularTextView(
                              text: 'Amount',
                              textColor: kWhiteColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ListView.builder(
                      padding: const EdgeInsets.all(0),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: salaryController.arrSalaryHistoryDetail.length,
                      itemBuilder: (context, index) {
                        var salaryHistoryDetail =
                            salaryController.arrSalaryHistoryDetail[index];
                        return salaryStructureView(salaryHistoryDetail);
                      },
                    ),
                  ],
                ),
              ),
            ),
          )),
      isScrollControlled: true,
    );
  }

  Widget salaryStructureView(detail.Data salaryHistoryDetail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [buildGroupedDisplayComponents(salaryHistoryDetail)],
    );
  }

  Widget buildGroupedDisplayComponents(detail.Data salaryHistoryDetail) {
    final componentGroups = salaryHistoryDetail.componentData ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: componentGroups.map((group) {
        final groupValues = group.values
                ?.where((value) => value.amount != null && value.amount != 0)
                .toList() ??
            [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Always show group name
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Text(
                group.displayGroupName ?? 'Unnamed Group',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Only show component rows if there are non-zero amounts
            if (groupValues.isNotEmpty)
              ...groupValues.map((value) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        child: Row(
                          children: [
                            Text(
                              value.displayName ?? 'N/A',
                              style: const TextStyle(fontSize: 13),
                            ),
                            const Spacer(),
                            Text(
                              '₹ ${value.amount!.toStringAsFixed(1)}',
                              style: const TextStyle(
                                fontSize: 13,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  )
              ),
            const SizedBox(height: 10,)
          ],
        );
      }).toList(),
    );
  }
}
