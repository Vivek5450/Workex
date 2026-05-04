import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/shimmer_loading_animation/shimmer_list_item.dart';
import 'package:workex_jobs_flutter/components/shimmer_loading_animation/shimmer_list_page.dart';
import 'package:workex_jobs_flutter/controller/document_locker_controller.dart';
import 'package:workex_jobs_flutter/model/profile/document_locker_response_model/document_locker_response_model.dart';
import 'package:workex_jobs_flutter/pages/profile/settings/document_locker/document_locker_parent_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class DocumentLocker extends StatefulWidget {
  const DocumentLocker({super.key});

  @override
  State<DocumentLocker> createState() => _DocumentLockerState();
}

class _DocumentLockerState extends State<DocumentLocker> {
  bool isLoading = false; // State to indicate if data is loading
  List<DocumentLockerResponseModel> data = []; // The real data from an API call

  // Instantiating the controller through GetX dependency injection.
  final DocumentLockerController controller =
      Get.put(DocumentLockerController());

  @override
  void dispose() {
    // Remove controller from memory when widget is disposed.
    Get.delete<DocumentLockerController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Clean up controller when navigating back.
        Get.delete<DocumentLockerController>();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back, color: kWhiteColor),
          ),
          centerTitle: false,
          iconTheme: const IconThemeData(color: kWhiteColor),
          backgroundColor: kBlueColor,
          title: const Text(
            'Document Locker',
            style: TextStyle(
              color: kWhiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),
          ),
        ),
        body: Obx(
          () {
            if (controller.showLoadingIndicator.value) {
              return const ShimmerListPage(itemCount: 5);
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                    child: Text(
                      'Your documents',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Divider(),
                  Expanded(
                    child: controller.documentList.isEmpty
                        ? const Center(child: Text("No Documents Found"))
                        : ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: controller.documentList.length,
                            itemBuilder: (context, index) {
                              final Data doc = controller.documentList[index];
                              return Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: ListTile(
                                      leading: doc.iconUrl != null &&
                                              doc.iconUrl!.isNotEmpty
                                          ? Image.network(
                                              doc.iconUrl!,
                                              width: 30,
                                              height: 30,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  const Icon(
                                                      Icons.image_not_supported),
                                            )
                                          : const Icon(Icons.description),
                                      title: Text(
                                        doc.displayValue ?? "Document",
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            doc.description ?? "",
                                            softWrap: true,
                                            style: TextStyle(
                                                fontSize: 15,
                                                color: kBlueGreyColor5),
                                          ),
                                          doc.statusText != null &&
                                                  doc.statusText!.isNotEmpty
                                              ? Html(
                                                  data: doc.statusText!,
                                                  style: {
                                                    "body": Style(
                                                        fontSize: FontSize(14.0),
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        margin: Margins.zero,
                                                        padding: HtmlPaddings(
                                                            left: HtmlPadding
                                                                .zero(),
                                                            right: HtmlPadding
                                                                .zero(),
                                                            bottom: HtmlPadding
                                                                .zero(),
                                                            top: HtmlPadding
                                                                .zero())),
                                                  },
                                                )
                                              : const SizedBox(),
                                        ],
                                      ),
                                      trailing: Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 15,
                                        color: kBlueGreyColor5,
                                      ),
                                      onTap: () {
                                        Get.to(DocumentLockerParentView(doc));
                                        // Handle tap for individual document if needed.
                                        print(
                                            'Tapped on document with id: ${doc.id}');
                                      },
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  ),
                                  const Divider(),
                                ],
                              );
                            },
                          ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}

// Widget _documents(DocumentLockerController controller) {
//     return const Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ListTile(
//           leading: Icon(Icons.vaccines_rounded),
//           title: Text(
//             'Vaccination Status',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Your Covid Vacinnatin status can be update here',
//                 softWrap: true,
//                 style: TextStyle(fontSize: 15),
//               ),
//               Text(
//                 'Data Not Entered',
//                 softWrap: true,
//                 style: TextStyle(
//                     color: kOrangeColor,
//                     fontWeight: FontWeight.w900,
//                     fontStyle: FontStyle.italic),
//               ),
//             ],
//           ),
//           trailing: Icon(
//             Icons.arrow_forward_ios_rounded,
//             size: 15,
//           ),
//         ),
//         Divider(),
//         ListTile(
//           leading: Icon(Icons.laptop_outlined),
//           title: Text(
//             'Banking',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Your Banking Information can be update here',
//                 softWrap: true,
//                 style: TextStyle(fontSize: 15),
//               ),
//               Text(
//                 'Data Not Entered',
//                 softWrap: true,
//                 style: TextStyle(
//                     color: kOrangeColor,
//                     fontWeight: FontWeight.w900,
//                     fontStyle: FontStyle.italic),
//               ),
//             ],
//           ),
//           trailing: Icon(
//             Icons.arrow_forward_ios_rounded,
//             size: 15,
//           ),
//         ),
//         Divider(),
//         ListTile(
//           leading: Icon(Icons.file_copy),
//           title: Text(
//             'Documents',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Your Aadhaar/Pan etc Documents can be update here',
//                 softWrap: true,
//                 style: TextStyle(fontSize: 15),
//               ),
//             ],
//           ),
//           trailing: Icon(
//             Icons.arrow_forward_ios_rounded,
//             size: 15,
//           ),
//         ),
//         Divider(),
//         ListTile(
//           leading: Icon(Icons.insert_page_break),
//           title: Text(
//             'Personal',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Your personal details (Address, Family details) can be update here',
//                 softWrap: true,
//                 style: TextStyle(fontSize: 15),
//               ),
//             ],
//           ),
//           trailing: Icon(
//             Icons.arrow_forward_ios_rounded,
//             size: 15,
//           ),
//         ),
//         Divider(),
//         ListTile(
//           leading: Icon(Icons.laptop_outlined),
//           title: Text(
//             'Employment Documents',
//             style: TextStyle(fontWeight: FontWeight.w900),
//           ),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Your Documents (payslips, Offer letter will lie here) can be updated here',
//                 softWrap: true,
//                 style: TextStyle(fontSize: 15),
//               ),
//               Text(
//                 'Document Submitted',
//                 softWrap: true,
//                 style: TextStyle(color: kYellow, fontWeight: FontWeight.w600),
//               ),
//             ],
//           ),
//           trailing: Icon(
//             Icons.arrow_forward_ios_rounded,
//             size: 15,
//           ),
//         ),
//         Divider(),
//       ],
//     );
// }
