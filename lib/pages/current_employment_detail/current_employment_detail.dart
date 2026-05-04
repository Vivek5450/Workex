import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/resignation_controller.dart';
import 'package:workex_jobs_flutter/model/dashboard/staff_basic_detail_response_model.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/resignation.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/custom_app_bar.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';

class CurrentEmploymentDetail extends StatefulWidget {
  final Data employee;

  const CurrentEmploymentDetail({super.key, required this.employee});

  @override
  State<CurrentEmploymentDetail> createState() =>
      _CurrentEmploymentDetailState();
}

class _CurrentEmploymentDetailState extends State<CurrentEmploymentDetail> {
  @override
  void initState() {
    super.initState();
    if (widget.employee.offboarding!.offBoardingStatus == "REQUESTED") {
      resignationController.getRequestedResignationDetail();
    }
  }

  final ResignationController resignationController =
      Get.put(ResignationController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LoadingOverlay(
        showLoader: resignationController.showLoadingIndicator.value,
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
            title: AppRegularTextView(
              text: resignationController.currentEmploymentTitle.value,
              textColor: kWhiteColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          body: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              companyIcon(),
              const SizedBox(
                height: 20,
              ),
              AppRegularTextView(
                text: widget.employee.basicDetails?.company?.popularName ?? '',
                fontSize: 20,
                textColor: kTextBlackColor,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(
                height: 10,
              ),
              AppRegularTextView(
                text: widget.employee.basicDetails?.designation?.name ?? '',
                fontSize: 15,
                textColor: kTextBlackColor,
              ),
              const SizedBox(
                height: 10,
              ),
              employmentActiveButton(),
              const SizedBox(
                height: 20,
              ),
              tableRow(),
              const SizedBox(
                height: 10,
              ),
              if (resignationController.resignationStatus.value != null &&
                  resignationController.resignationStatus.value != "REQUESTED")
                resignationBox()
              else
                resignationStatusBox()
            ],
          ),
        ),
      ),
    );
  }

  Widget companyIcon() {
    return Center(
      child: Container(
        decoration: BoxDecoration(
            color: kGreyColor4, borderRadius: BorderRadius.circular(6)),
        child: Image.asset(
          Assets.icCompanyProfileIconIcon,
          height: 85,
          width: 85,
        ),
      ),
    );
  }

  Widget employmentActiveButton() {
    return Container(
      decoration: BoxDecoration(
          color: kGreenColor, borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        child: Obx(
          () => AppRegularTextView(
            text: resignationController.activeLabel.value,
            textColor: kWhiteColor,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget tableRow() {
    return Obx(() {
      final rows = [
        {
          'label': resignationController.departmentLabel.value,
          'value': widget.employee.basicDetails?.department?.displayName ?? ''
        },
        {
          'label': resignationController.employeeCode.value,
          'value': widget.employee.basicDetails?.employeeCode ?? ''
        },
        {
          'label': resignationController.branchLabel.value,
          'value': widget.employee.basicDetails?.branch?.name ?? ''
        },
        {
          'label': resignationController.managerLabel.value,
          'value': widget.employee.basicDetails?.reportingTo?.name ?? ''
        },
        {
          'label': resignationController.hintMonthlySalary.value,
          'value': '₹  ${widget.employee.payrollConfig?.salary ?? ''}'
        },
        {
          'label': resignationController.crnCode.value,
          'value': widget.employee.attendanceConfig?.crn ?? ''
        },
        {
          'label': resignationController.location.value,
          'value': widget.employee.basicDetails?.branch?.addressJson?.city ?? ''
        },
        {
          'label': resignationController.joiningDate.value,
          'value': DateTimeUtils().getFormattedDate(
                  inputDate: widget.employee.basicDetails?.joiningDate,
                  pattern: 'd MMM,yyyy') ??
              ''
        },
      ];

      const Color oddRowColor = Colors.white;
      final Color evenRowColor = kGreyColor; // light grey background

      TableRow buildRow(String label, String value, Color bgColor) {
        return TableRow(
          children: [
            Container(
              color: bgColor,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: 30,
              alignment: Alignment.centerLeft,
              child: AppRegularTextView(
                text: label,
                fontSize: 12,
                textColor: kTextBlackColor,
                fontWeight: FontWeight.w200,
              ),
            ),
            Container(
              color: bgColor,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: 30,
              alignment: Alignment.centerRight,
              child: AppRegularTextView(
                text: value,
                fontSize: 12,
                textColor: kTextBlackColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        );
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Table(
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(3),
          },
          border: TableBorder.all(color: kGreyColor2),
          children: List.generate(rows.length, (index) {
            final row = rows[index];
            final bgColor = index.isEven ? evenRowColor : oddRowColor;
            return buildRow(row['label']!, row['value']!, bgColor);
          }),
        ),
      );
    });
  }

  Widget resignationBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GestureDetector(
        onTap: () => Get.to(() => const Resignation()),
        child: SizedBox(
          child: Card(
            color: kWhiteColor,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(0))),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        Assets.isExitStaff,
                        color: kGreyColor3,
                        height: 20,
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppRegularTextView(
                            text: LocalizationService
                                .strings.button_apply_resignation,
                            textColor: kBlue,
                          ),
                          AppRegularTextView(
                            text: LocalizationService
                                .strings.button_apply_resignation_desc,
                            fontSize: 12,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget resignationStatusBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE9F3FF),
                borderRadius: BorderRadius.circular(0),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(
                        Assets.isExitStaff,
                        color: kGreyColor3,
                        height: 23,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      AppRegularTextView(
                        text: resignationController.resignationStatusText.value,
                        fontSize: 15,
                        textColor: Colors.black,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: kGreenColor5, width: 2)),
                        child: const CircleAvatar(
                          maxRadius: 6,
                          backgroundColor: kGreenColor,
                          child: Icon(
                            Icons.check,
                            size: 10,
                            color: kWhiteColor,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: kGreyColor3,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: kGreyColor5, width: 2)),
                        child: CircleAvatar(
                            maxRadius: 6,
                            backgroundColor: kGreyColor3,
                            child: const SizedBox()),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          overflow: TextOverflow.clip,
                          resignationController.appliedForResignationText.value,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                      AppRegularTextView(
                        text:
                            resignationController.resignationAcceptedText.value,
                        textColor: kTextBlackColor,
                        fontSize: 10,
                      ),
                    ],
                  )
                ],
              )),
          const SizedBox(height: 12),
          Obx(
            () => Text(
              resignationController.lastWorkingDay.value,
              // (DateTimeUtils()
              //   .getFormattedDate(
              //       inputDate: resignationController.lastWorkingDate.value,
              //       pattern: 'd MMM,yyyy')),
              style: const TextStyle(
                  fontSize: 10,
                  color: kTextBlackColor,
                  fontWeight: FontWeight.w200),
            ),
          ),
        ],
      ),
    );
  }
}
