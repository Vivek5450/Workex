import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/shimmer_loading_animation/shimmer_list_item.dart';
import 'package:workex_jobs_flutter/components/shimmer_loading_animation/shimmer_list_page.dart';
import 'package:workex_jobs_flutter/controller/document_locker_controller.dart';
import 'package:workex_jobs_flutter/model/profile/document_locker_response_model/document_locker_response_model.dart';
import 'package:workex_jobs_flutter/pages/profile/settings/document_locker/widgets/document_locker_child_widgets.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class DocumentLockerChildView extends StatefulWidget {
  final String parentId;

  const DocumentLockerChildView(this.parentId, {super.key});

  @override
  State<DocumentLockerChildView> createState() =>
      _DocumentLockerChildViewState();
}

class _DocumentLockerChildViewState extends State<DocumentLockerChildView> {
  final DocumentLockerController controller =
      Get.put(DocumentLockerController());
  String pdfUrl = '';

  @override
  void initState() {
    super.initState();
    controller.documentChild.clear();
    controller.pickedFiles.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getChildData(widget.parentId); // run after first frame, safe to call setState / Obx updates
    });

    controller.validationMap.clear();

    ///For clear the uploaded the value without save changes..
  }



  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LoadingOverlay(
        showLoader: controller.showLoadingIndicator.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: false,
            titleSpacing: 0,
            leading: GestureDetector(
              onTap: () {
                Get.back();
                // controller.hasUnsavedChanges.value = false;
                //For the value unsaved changes show alert false
              },
              child: const Icon(Icons.arrow_back, color: kTextBlackColor),
            ),
            iconTheme: const IconThemeData(color: kBlueColor),
            backgroundColor: kWhiteColor,
            title: Text(
              controller.displayValue.value,
              style: const TextStyle(
                color: kTextBlackColor,
                fontWeight: FontWeight.bold,
                fontSize: 18
              ),
            ),
          ),
          body: Column(
            children: [
              if (controller.hasUnsavedChanges.value)
                Container(
                  color: Colors.orange,
                  width: double.infinity,
                  height: 20,
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: const SafeArea(
                    bottom: false,
                    child: Row(
                      children: [
                        Icon(Icons.warning, color: Colors.white, size: 10),
                        SizedBox(width: 4),
                        Text(
                          'Unsaved Changes! Please click Save button to save the changes.',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: controller.documentChild.isEmpty
                    ? ShimmerListPage(itemCount: controller.documentList.isNotEmpty ? controller.documentList.length : 6)
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 5),
                        itemCount: controller.documentChild.length,
                        itemBuilder: (context, index) {
                          final attribute = controller.documentChild[index];
                          final dataType = attribute?.dataType?.toUpperCase();
                          Widget fieldWidget;
                          final statusText = attribute.statusText ?? '';
                          final label = attribute.displayValue ?? '';

                          if (attribute == null || dataType == null) {
                            return const SizedBox.shrink();
                          }

                          switch (dataType) {
                            case 'STRING':
                              final isEditable =
                                  attribute.editableInMarketplace != false;
                              final controllerKey =
                                  attribute.attributeCode ?? 'string_$index';
                              final textController =
                                  controller.getController(controllerKey);
                              final parentAttrs = controller.documentList.isNotEmpty && index < controller.documentList.length
                                  ? controller.documentList[index].parentAttributes
                                  : [];
                              final hasCompletion = parentAttrs != null &&
                                  parentAttrs.isNotEmpty &&
                                  (parentAttrs.first.totalCompleted ?? 0) > 0;
                              controller.initValidation(controllerKey);

                              fieldWidget = isEditable
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (textController.text.trim().isNotEmpty||hasCompletion &&
                                            statusText.isNotEmpty) ...[
                                          submittedBox(statusText),
                                          const SizedBox(
                                            height: 12,
                                          ),
                                        ],
                                        stringInputWidget(
                                          labelText:
                                              attribute.displayValue ?? '',
                                          controller: textController,
                                          onChanged: () {
                                            controller.markChangeDetected(
                                                attribute.attributeCode);
                                            controller.validateInput(
                                              attribute.attributeCode ?? '',
                                              textController.text,
                                              attribute.regexValidation,
                                            );
                                            if (!controller.isValidField(attribute.attributeCode)) {
                                              controller.invalidAttributeCode.value = attribute.attributeCode!;
                                              controller.suggestionMessage.value = attribute.suggestion ?? 'Invalid input';
                                            }
                                          },
                                          focusNode:
                                              controller.getFocusNode(controllerKey),
                                          regexValidation:
                                              attribute.regexValidation,
                                          errorMessage:
                                              attribute.suggestion,
                                          isValid: controller.validationMap[
                                                  attribute
                                                      .attributeCode] ??
                                              true.obs,
                                        ),
                                      ],
                                    )
                                  : readOnlyFieldWidget(
                                      label: attribute.displayValue ?? '',
                                      value: 'Not Added',
                                    );
                              break;

                            case "INTEGER":
                              final isComplete = attribute.value != null;
                              final statusText = attribute.statusText ?? '';

                              fieldWidget = Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isComplete && statusText.isNotEmpty) ...[
                                    submittedBox(statusText),
                                    const SizedBox(height: 12),
                                  ],
                                  intagerInputWidget(
                                    labelText: attribute.displayValue ?? '',
                                    controller: controller.getController(
                                        attribute.attributeCode ??
                                            'string_$index'),
                                    focusNode: controller.getFocusNode(
                                        attribute.attributeCode ??
                                            'string_$index'),
                                    onChanged: () =>
                                        controller.markChangeDetected(
                                            attribute.attributeCode),
                                  ),
                                ],
                              );
                              break;

                            case "BOOLEAN":
                              final isComplete = attribute.value != null;
                              fieldWidget = Obx(() {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (isComplete &&
                                        statusText.isNotEmpty) ...[
                                      submittedBox(statusText),
                                      const SizedBox(height: 12),
                                    ],
                                    booleanAttributeWidget(
                                      index,
                                      attribute.displayValue ?? '',
                                      attribute.longDesc ?? '',
                                      controller.switchStates[index].value!,
                                      // ← observe value
                                      (val) {
                                        controller.switchStates[index].value =
                                            val;
                                        controller.markChangeDetected(
                                            attribute.attributeCode);
                                      },
                                    ),
                                  ],
                                );
                              });
                              break;

                            case "DOCUMENT_URL":
                              fieldWidget = Obx(() {
                                final attributeKey =
                                    attribute.attributeCode ?? 'doc_$index';
                                final pickedFile =
                                    controller.pickedFiles[attributeKey];
                                 controller.remoteUrl = attribute.value ?? '';
                                print(
                                    'pickedFiles map: ${controller.pickedFiles}');

                                final hasRemoteData =
                                    controller. remoteUrl != null && controller.remoteUrl.isNotEmpty;
                                final hasNewPickedFile = pickedFile != null &&
                                    pickedFile.existsSync();
                                final shouldShowSubmittedBox =
                                    hasRemoteData && hasNewPickedFile;

                                if (hasNewPickedFile) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (shouldShowSubmittedBox)
                                        submittedBox(statusText),
                                      if (pickedFile.path
                                          .toLowerCase()
                                          .endsWith('.pdf')) ...[
                                        buildPdfPreviewCard(
                                            pickedFile, attributeKey, context,
                                            displayValue:
                                                attribute.displayValue!,
                                            longDesc: attribute.longDesc!),
                                      ] else ...[
                                        buildImagePreview(
                                            pickedFile, context, attributeKey,
                                            attribute: attribute),
                                      ],
                                      const Divider(color: Colors.black45),
                                    ],
                                  );
                                } else if (hasRemoteData) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      submittedBox(statusText),
                                      if (Uri.parse(controller.remoteUrl)
                                          .path
                                          .toLowerCase()
                                          .endsWith('.pdf')) ...[
                                        buildNetworkPdfPreviewCard(
                                            controller.remoteUrl, attributeKey, context,
                                            displayValue:
                                                attribute.displayValue!,
                                            longDesc: attribute.longDesc!),
                                      ] else ...[
                                        buildNetworkImagePreview(
                                            controller.remoteUrl, context, attributeKey,
                                            attribute: attribute),
                                        const Divider(color: Colors.black45),
                                      ]
                                    ],
                                  );
                                } else {
                                  return documentUploadWidget(
                                    displayValue: attribute.displayValue ?? '',
                                    onTap: () {
                                      showDocumentPicker(context, attributeKey);
                                    },
                                  );
                                }
                              });
                              break;

                            case "ENUM":
                              final options =
                                  (attribute.enumCsv ?? "").split(",");
                              final selectedValueRx =
                                  controller.selectedEnumValues[index];

                              fieldWidget = Obx(() {
                                final selectedValue =
                                    selectedValueRx?.value ?? '';
                                final hasInitialValue =
                                    selectedValue.isNotEmpty &&
                                        statusText.isNotEmpty;

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (hasInitialValue) ...[
                                      submittedBox(statusText),
                                      const SizedBox(height: 12),
                                    ],
                                    enumSelectorWidget(
                                      label: attribute.displayValue ?? '',
                                      options: options,
                                      selectedValue: selectedValue,
                                      onChanged: (val) {
                                        if (selectedValue != val) {
                                          selectedValueRx?.value = val;
                                          controller.markChangeDetected(
                                              attribute.attributeCode);
                                        }
                                      },
                                    ),
                                  ],
                                );
                              });
                              break;

                            case "DATE":
                              final isComplete = attribute.value != null;
                              fieldWidget = Column(
                                children: [
                                  if (isComplete && statusText.isNotEmpty) ...[
                                    submittedBox(statusText),
                                    const SizedBox(height: 12),
                                  ],
                                  datePickerWidget(
                                    context: context,
                                    labelText: attribute.displayValue ?? '',
                                    controller: controller.getController(
                                        attribute.attributeCode ??
                                            'date_$index'),
                                    onChange: () =>
                                        controller.markChangeDetected(
                                            attribute.attributeCode),
                                  ),
                                ],
                              );
                              break;

                            default:
                              fieldWidget = const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 3, right: 6, left: 6, bottom: 3),
                                child: fieldWidget,
                              ),
                              if (dataType != "DOCUMENT_URL")
                                const Divider(
                                  color: Colors.black45,
                                ),
                            ],
                          );
                        },
                      ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 4.0, vertical: 6),
                child: Obx(() {
                  final canSave = controller.hasUnsavedChanges.value;
                  return saveButton(canSave, onPressed: () async {
                    final result = await controller.saveChanges(context);
                    if (result.success) {
                      showSuccessDialog(context, result.displayValue!);
                    } else if (result.message.isNotEmpty) {
                      Utils.showToastMessage(message: result.message);
                    }
                  });
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget submittedBox(String statusText) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: const BorderRadius.all(Radius.circular(4)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        children: [
          const Icon(
            Icons.warning,
            size: 16,
            color: Colors.grey,
          ),
          const SizedBox(
            width: 12,
          ),
          Html(
            data: statusText,
            style: {
              "body": Style(margin: Margins.zero, padding: HtmlPaddings.all(0)),
            },
          ),
        ],
      ),
    );
  }

  void showSuccessDialog(BuildContext context, String fieldLabel) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Stack(
          clipBehavior: Clip.none, // Allows overflowing widget
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'Uploaded Successfully',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$fieldLabel uploaded successfully!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Got It',
                      style: TextStyle(
                          color: Colors.blue, fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
            ),
            Positioned(
              top: -30, // Moves icon above the border
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green, // Alert background color
                ),
                child: const Icon(
                  Icons.check,
                  color: kWhiteColor,
                  size: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
