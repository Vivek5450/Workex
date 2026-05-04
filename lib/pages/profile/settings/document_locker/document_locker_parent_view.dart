import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/shimmer_loading_animation/shimmer_list_page.dart';
import 'package:workex_jobs_flutter/controller/document_locker_controller.dart';
import 'package:workex_jobs_flutter/model/profile/document_locker_response_model/document_locker_response_model.dart';
import 'package:workex_jobs_flutter/pages/profile/settings/document_locker/document_locker_child_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class DocumentLockerParentView extends StatelessWidget {
  final Data document;

  const DocumentLockerParentView(this.document, {super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DocumentLockerController>();
    final Data doc = document;

    controller.simulateLoading();

    return Scaffold(
        appBar: AppBar(
          centerTitle: false,
          titleSpacing: 0,
          leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back, color: kWhiteColor),
          ),
          iconTheme: const IconThemeData(color: kWhiteColor),
          backgroundColor: kBlueColor,
          title: Text(
            doc.displayValue ?? 'Document Details',
            style: const TextStyle(
              fontSize: 18,
              color: kWhiteColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Obx(
          () {
            if (controller.isLoading.value) {
              return ShimmerListPage(
                  itemCount: doc.parentAttributes?.length ?? 0);
            }
            return ListView.builder(
              itemCount: doc.parentAttributes!.length,
              itemBuilder: (context, index) {
                final attribute = doc.parentAttributes![index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: ListTile(
                        // leading: doc.iconUrl != null &&
                        //         doc.iconUrl!.isNotEmpty
                        //     ? Image.network(
                        //         doc.iconUrl!,
                        //         width: 30,
                        //         height: 30,
                        //         errorBuilder: (context, error, stackTrace) =>
                        //             const Icon(Icons.image_not_supported),
                        //       )
                        //     : const Icon(Icons.description),
                        leading: const Icon(Icons.description),
                        title: Text(
                          attribute.displayValue ?? 'No Description',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        subtitle: attribute.statusText != null &&
                                attribute.statusText!.isNotEmpty
                            ? Html(
                                data: attribute.statusText!,
                                style: {
                                  "body": Style(
                                    fontSize: FontSize(14.0),
                                    fontWeight: FontWeight.w900,
                                    margin: Margins.zero,
                                    padding: HtmlPaddings(
                                      left: HtmlPadding.zero(),
                                      right: HtmlPadding.zero(),
                                      top: HtmlPadding.zero(),
                                      bottom: HtmlPadding.zero(),
                                    ),
                                  ),
                                },
                              )
                            : const SizedBox(),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 15,
                        ),
                        onTap: () {
                          // Handle tap event if needed.
                          final childDoc = doc.parentAttributes![index];
                          Get.to(() => DocumentLockerChildView(childDoc.id!));
                          print(childDoc);
                        },
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    const Divider(),
                  ],
                );
              },
            );
          },
        ));
  }
}
