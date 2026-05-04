import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workex_jobs_flutter/controller/document_locker_controller.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

import '../../../../../model/profile/document_locker_response_model/document_locker_response_model.dart';

final DocumentLockerController controller = Get.put(DocumentLockerController());

// Image preview widget
Widget buildImagePreview(
  File file,
  BuildContext context,
  String attributeKey, {
  required ChildAttributes attribute,
}) {
  return Column(
    children: [
      GestureDetector(
        onTap: () => showDocumentPicker(context, attributeKey),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child:
              Center(child: Image.file(file, height: 150, fit: BoxFit.cover)),
        ),
      ),
      buildActionRow(context, attribute, attributeKey)
    ],
  );
}

// PDF preview card widget
Widget buildPdfPreviewCard(File file, String key, BuildContext context,
    {required String displayValue, required String longDesc}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
    margin: const EdgeInsets.symmetric(vertical: 8),
    decoration: const BoxDecoration(
      color: kBgCardColor,
      borderRadius: BorderRadius.all(Radius.circular(4))
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
            width: 30,
            height: 30,
            child: Image.asset(
              'assets/images/ic_pdf.png',
              fit: BoxFit.cover,
            )),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(displayValue,
                  style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
              Text(longDesc,
                  style: TextStyle(fontSize: 15, color: kBlueGreyColor5)),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: () {
                  showDocumentPicker(context, key);
                },
                child: const Text("Upload Again",
                    style: TextStyle(
                        color: Color(0xFF01D58B), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        GestureDetector(
          child: Container(
            padding:
                const EdgeInsets.only(left: 4, right: 8, top: 6, bottom: 6),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(6)),
              color: Color(0xFF01D58B),
            ),
            child: const Row(
              children: [
                Icon(Icons.download, size: 12, color: Colors.white),
                SizedBox(width: 4),
                Text(
                  'Download',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          onTap: () async {
            final String urlString = controller.uploadedUrls[key]!;
            if (urlString.isNotEmpty) {
              await controller.downloadPdfFile(urlString, context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("PDF file not found")),
              );
            }
          },
        )
      ],
    ),
  );
}

// Network image preview widget
Widget buildNetworkImagePreview(
  String imageUrl,
  BuildContext context,
  String attributeKey, {
  required ChildAttributes attribute,
}) {
  return Column(
    children: [
      GestureDetector(
        onTap: () => showDocumentPicker(context, attributeKey),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: Image.network(
              imageUrl,
              height: 150,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child; // Image has loaded
                }
                // While the image is loading, show a progress indicator
                return SizedBox(
                  height: 150,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: kGreyColor5,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  'https://lh5.googleusercontent.com/proxy/t08n2HuxPfw8OpbutGWjekHAgxfPFv-pZZ5_-uTfhEGK8B5Lp-VN4VjrdxKtr8acgJA93S14m9NdELzjafFfy13b68pQ7zzDiAmn4Xg8LvsTw1jogn_7wStYeOx7ojx5h63Gliw',
                  height: 150,
                  width: 200,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
        ),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: const Row(
              children: [
                Icon(Icons.upload, color: Color(0xFF01D58B), size: 12),
                SizedBox(width: 4),
                Text(
                  'Upload Again',
                  style: TextStyle(
                    color: Color(0xFF01D58B),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            onTap: () {
              showDocumentPicker(context, attributeKey);
            },
          ),
          Flexible(
            child: Text(
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              attribute.displayValue ?? 'Document',
              style: TextStyle(fontSize: 14, color: kBlueGreyColor5),
            ),
          ),
          GestureDetector(
            child: Container(
              padding:
                  const EdgeInsets.only(left: 4, right: 8, top: 6, bottom: 6),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                color: Color(0xFF01D58B),
              ),
              child: const Row(
                children: [
                  Icon(Icons.download, size: 12, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Download',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
            onTap: () async {
              final uploadedUrl = imageUrl;
              final url = uploadedUrl?.isNotEmpty == true
                  ? uploadedUrl
                  : attribute.value;
              if (url == null || url.isEmpty) {
                Utils.showToastMessage(message: 'No file URL available');
                return;
              }

              final uri = Uri.tryParse(url);
              if (uri == null || !await canLaunchUrl(uri)) {
                Utils.showToastMessage(message: 'Could not launch URL');
                return;
              }

              await launchUrl(uri, mode: LaunchMode.externalApplication);
              print('URL:${uri}');
            },
          ),
        ],
      )
    ],
  );
}

// Network image preview widget
Widget buildNetworkPdfPreviewCard(String file, String key, BuildContext context,
    {required String displayValue, required String longDesc}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
    margin: const EdgeInsets.symmetric(vertical: 6),
    decoration: const BoxDecoration(
      color: kBgCardColor,
      borderRadius: BorderRadius.all(Radius.circular(4))
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
            width: 30,
            height: 30,
            child: Image.asset(
              'assets/images/ic_pdf.png',
              fit: BoxFit.cover,
            )),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(displayValue,
                  style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 16)),
              Text(longDesc,
                  style: TextStyle(fontSize: 15, color: kBlueGreyColor5)),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: () {
                  showDocumentPicker(context, key);
                },
                child: const Text("Upload Again",
                    style: TextStyle(
                        color: Color(0xFF01D58B), fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        GestureDetector(
          child: Container(
            padding:
                const EdgeInsets.only(left: 4, right: 8, top: 6, bottom: 6),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(6)),
              color: Color(0xFF01D58B),
            ),
            child: const Row(
              children: [
                Icon(Icons.download, size: 12, color: Colors.white),
                SizedBox(width: 4),
                Text(
                  'Download',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          onTap: () async {
            final String urlString = file;
            if (urlString.isNotEmpty) {
              await controller.downloadPdfFile(urlString, context);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("PDF file not found")),
              );
            }
          },
        )
      ],
    ),
  );
}

// Action row widget
Widget buildActionRow(
  BuildContext context,
  ChildAttributes attribute, // Explicit type
  String attributeKey,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      GestureDetector(
        child: const Row(
          children: [
            Icon(Icons.upload, color: Color(0xFF01D58B), size: 12),
            SizedBox(width: 4),
            Text(
              'Upload Again',
              style: TextStyle(
                color: Color(0xFF01D58B),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        onTap: () {
          showDocumentPicker(context, attributeKey);
        },
      ),
      Flexible(
        child: Text(
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          attribute.displayValue ?? 'Document',
          style: TextStyle(fontSize: 14, color: kBlueGreyColor5),
        ),
      ),
      GestureDetector(
        child: Container(
          padding: const EdgeInsets.only(left: 4, right: 8, top: 6, bottom: 6),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(6)),
            color: Color(0xFF01D58B),
          ),
          child: const Row(
            children: [
              Icon(Icons.download, size: 12, color: Colors.white),
              SizedBox(width: 4),
              Text(
                'Download',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
        onTap: () async {
          final uploadedUrl = controller.uploadedUrls[attributeKey];
          final url =
              uploadedUrl?.isNotEmpty == true ? uploadedUrl : attribute.value;
          if (url == null || url.isEmpty) {
            Utils.showToastMessage(message: 'No file URL available');
            return;
          }

          final uri = Uri.tryParse(url);
          if (uri == null || !await canLaunchUrl(uri)) {
            Utils.showToastMessage(message: 'Could not launch URL');
            return;
          }

          await launchUrl(uri, mode: LaunchMode.externalApplication);
          print('URL:${uri}');
        },
      ),
    ],
  );
}

// Document picker function
void showDocumentPicker(BuildContext context, String key) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.only(
          top: 15.0,
          right: 15.0,
          left: 15.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Please select an option',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                buildPickerOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  bgColor: const Color(0xFF6137FD),
                  onTap: () {
                    controller.pickFromCamera(key);
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(
                  width: 40,
                ),
                buildPickerOption(
                  icon: Icons.image,
                  label: 'Gallery',
                  bgColor: const Color(0xFF43D7B5),
                  onTap: () {
                    controller.pickFromGallery(key);
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(
                  width: 40,
                ),
                buildPickerOption(
                  icon: Icons.picture_as_pdf,
                  label: 'Pdf',
                  bgColor: const Color(0xFFF8B700),
                  onTap: () {
                    controller.pickPDF(key, context);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}

// Boolean attribute widget
Widget booleanAttributeWidget(int index, String title, String subtitle,
    bool value, ValueChanged<bool> onChanged) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(fontSize: 14, color: kBlueGreyColor5),
            ),
          ],
        ),
      ),
      Row(
        children: [
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.pinkAccent,
          ),
          const SizedBox(width: 4),
          Text(
            value ? 'Yes' : 'No',
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    ],
  );
}

// Document upload widget
Widget documentUploadWidget({
  required String displayValue,
  required VoidCallback onTap,
}) {
  return Column(
    children: [
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 150,
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child:  Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add_circle_outline, size: 26, color: Colors.black26),
                const SizedBox(height: 8),
                Text(
                  LocalizationService.strings.label_add_documents,
                  style: const TextStyle(color: Colors.black54,fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          displayValue,
          style: TextStyle(
            fontSize: 14,
            color: kBlueGreyColor5,
          ),
        ),
      ),
      const Divider(
        color: Colors.black45,
      ),
    ],
  );
}

// Picker option widget
Widget buildPickerOption({
  required IconData icon,
  required String label,
  required Color bgColor,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: bgColor,
          child: Icon(icon, color: Colors.white, size: 22),
        ),
        const SizedBox(height: 8),
        Text(label),
      ],
    ),
  );
}

// String input widget
Widget stringInputWidget({
  required String labelText,
  required TextEditingController controller,
  required FocusNode focusNode,
  required VoidCallback onChanged,
  String? regexValidation,
  String? errorMessage,
  required RxBool isValid,
}) {
  bool validate(String value) {
    if (regexValidation == null || regexValidation.isEmpty) return true;
    return RegExp(regexValidation).hasMatch(value.trim());
  }

  final tooltipKey = GlobalKey<State<Tooltip>>();
  return Obx(() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          cursorColor: focusNode.hasFocus ? Colors.red : Colors.grey,
          onChanged: (value) {
            onChanged();
            isValid.value = validate(value);
            if (!isValid.value) {
              final dynamic tooltip = tooltipKey.currentState;
              tooltip?.ensureTooltipVisible();
            }
          },
          decoration: InputDecoration(
            labelText: labelText,
            labelStyle: TextStyle(
              color: focusNode.hasFocus ? Colors.blue : Colors.grey,
            ),
            border: const OutlineInputBorder(),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.blue),
              borderRadius: BorderRadius.circular(4),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: focusNode.hasFocus ? Colors.blue : Colors.grey,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            suffixIcon: (!isValid.value)
                ? const Icon(Icons.error, color: Colors.red)
                : null,
          ),
        ),
        if (!isValid.value) const SizedBox(height: 4),
        if (!isValid.value) suggestionMessage(errorMessage),
      ],
    );
  });
}

Widget suggestionMessage(String? errorMessage) {
  return Container(
    margin: const EdgeInsets.only(left: 10, right: 10),
    // spacing below textfield
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.circular(4),
      border: const Border(top: BorderSide(color: Colors.red, width: 3)),
    ),
    child: Text(
      errorMessage ?? 'Invalid input',
      style: const TextStyle(color: Colors.white, fontSize: 14),
    ),
  );
}

Widget readOnlyFieldWidget({required String label, required String value}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontSize: 13, color: Colors.grey),
      ),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(fontSize: 15, color: Colors.black54),
      ),
      const Divider(),
    ],
  );
}

Widget intagerInputWidget({
  required String labelText,
  required TextEditingController controller,
  required FocusNode focusNode,
  required VoidCallback onChanged,
}) {
  return StatefulBuilder(
    builder: (context, setState) {
      focusNode.addListener(() {
        setState(() {}); // Rebuilds when focus changes
      });

      return TextField(
        keyboardType: const TextInputType.numberWithOptions(),
        controller: controller,
        focusNode: focusNode,
        cursorColor: focusNode.hasFocus ? Colors.red : Colors.grey,
        onChanged: (_) => onChanged(),
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(
            color: focusNode.hasFocus ? Colors.blue : Colors.grey,
          ),
          border: const OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue),
            borderRadius: BorderRadius.circular(4),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: focusNode.hasFocus ? Colors.blue : Colors.grey,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        ),
      );
    },
  );
}

Widget enumSelectorWidget({
  required String label,
  required List<String> options,
  required String selectedValue,
  required Function(String) onChanged,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      const SizedBox(height: 4),
      StatefulBuilder(
        builder: (context, setState) {
          List<Widget> optionWidgets = [];

          for (String option in options) {
            final isSelected = option == selectedValue;

            optionWidgets.add(
              GestureDetector(
                onTap: () {
                  setState(() {});
                  onChanged(option);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF216AFE)
                        : Colors.transparent,
                    border: Border.all(
                        color: isSelected
                            ? const Color(0xFF216AFE)
                            : Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    option,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey,
                      fontWeight: FontWeight.w500,

                    ),
                  ),
                ),
              ),
            );
          }
          return Wrap(
            spacing: 12,
            children: optionWidgets,
          );
        },
      ),
    ],
  );
}

Widget datePickerWidget({
  required BuildContext context,
  required String labelText,
  required TextEditingController controller,
  DateTime? initialDate,
  required VoidCallback onChange,
}) {
  final focusNode = FocusNode();
  return GestureDetector(
    onTap: () async {
      DateTime now = DateTime.now();
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate ?? now,
        firstDate: DateTime(1900),
        lastDate: DateTime(now.year + 5),
      );

      if (picked != null) {
        controller.text = "${picked.year}-"
            "${picked.month.toString().padLeft(2, '0')}-"
            "${picked.day.toString().padLeft(2, '0')}";
        onChange();
      }
    },
    child: AbsorbPointer(
      child: TextField(
        cursorColor: Colors.red,
        controller: controller,
        focusNode: focusNode,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(
            color: focusNode.hasFocus ? Colors.blue : Colors.grey,
          ),
          border: const OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.blue,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: focusNode.hasFocus ? Colors.blue : Colors.grey,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
      ),
    ),
  );
}

Widget saveButton(bool hasChanges, {required VoidCallback onPressed}) {
  return ElevatedButton(
    onPressed: hasChanges ? onPressed : null, // Set your saving logic here
    style: ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(50),
      backgroundColor:
          hasChanges ? const Color(0xFF01D58B) : Colors.grey.shade400,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
    child: const Text('Save', style: TextStyle(color: Colors.white)),
  );
}
