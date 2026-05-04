import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/model/file_upload/file_model.dart';
import 'package:workex_jobs_flutter/model/upload_selfie/single_photo_upload_response_model.dart';
import 'package:workex_jobs_flutter/repositry/profile/document_repository.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';
import 'package:workex_jobs_flutter/utils/network_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

import '../model/profile/document_locker_response_model/document_locker_response_model.dart'
    as documentLocker;
import '../model/profile/document_locker_response_model/document_locker_response_model.dart' show ChildAttributes, ParentAttributes;

class DocumentLockerController extends GetxController {
  var documentChild = <ChildAttributes>[].obs; // Make sure to define this
  var displayValue = ''.obs;
  String? parentId;
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, FocusNode> _focusNodes = {};
  RxList<String> changedAttributes = <String>[].obs;
  RxBool hasUnsavedChanges = false.obs;

  RxBool showLoadingIndicator = false.obs;
  RxList<documentLocker.Data> documentList = <documentLocker.Data>[].obs;
  RxList<Data> arrSinglePhoto = <Data>[].obs;
  RxString photoUrl = ''.obs;
  RxString pdfUrl = ''.obs;
  DocumentRepository repository = DocumentRepository();

  var pickedImageFiles = <String, File>{}.obs;

  var isLoading = true.obs;
  var selectedPaymentMode = ''.obs;


  final RxList<RxBool> switchStates = <RxBool>[].obs;
  String? id='';
  var selectedEnumValues = <int, RxString>{}.obs;
  final pickedFiles = <String, File>{}.obs;
  final uploadedUrls = <String, String>{}.obs;
  var refreshTrigger = 0.obs;
  var remoteUrl = null;
  String downloadUrl = '';
  bool isValid = true;


  @override
  void onInit() {
    super.onInit();
    getDocumentLockerList();
  }

  final Map<String, RxBool> validationMap = {};

  void initValidation(String key) {
    if (!validationMap.containsKey(key)) {
      validationMap[key] = true.obs;
    }
  }

  final RxString invalidAttributeCode = ''.obs;
  final RxString suggestionMessage = ''.obs;

  bool isValidField(String? code) {
    if (code == null) return true;
    return validationMap[code]?.value ?? true;
  }

  void validateInput(String key, String value, String? regex) {

    if (regex != null && regex.isNotEmpty) {
      isValid = RegExp(regex).hasMatch(value.trim());
    }
    validationMap[key]?.value = isValid;
  }

  void initializeSwitchStates(int length) {
    switchStates.clear();
    for (int i = 0; i < length; i++) {
      switchStates.add(false.obs); // or initial value if you have one
    }
  }
  void markChangeDetected([String? attributeCode]) {
    hasUnsavedChanges.value = true;
    if (attributeCode != null) {
      changedAttributes.add(attributeCode);
    }
  }

  final ImagePicker _picker = ImagePicker();

  void setPickedFile(String key, File file) {
    pickedFiles[key] = file;
    markChangeDetected(key);
  }

  void simulateLoading() async {
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
  }


  Future<void> getDocumentLockerList() async {
    showLoadingIndicator.value = true;
    try {
      final dynamic response = await repository.getDocumentLocker();
      final Map<String, dynamic> jsonResponse =
          response as Map<String, dynamic>;
      documentLocker.DocumentLockerResponseModel responseModel =
          documentLocker.DocumentLockerResponseModel.fromJson(jsonResponse);
      if (responseModel.data != null) {
        documentList.clear();
        documentList.assignAll(responseModel.data ?? []);
      }
      print('Response Message :: ${responseModel.message}');
      print('Response Data :: ${responseModel.data?.length}');
      showLoadingIndicator.value = false;
    } catch (e, st) {
      showLoadingIndicator.value = false;
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> uploadSingleSelfie(String attributeCode,String imagePath) async {
    try {
      showLoadingIndicator.value = true;
      //Creating File Instance for Path and Name
      File file = File(imagePath);
      String fileName = file.path.split('/').last;
      Uint8List uint8List = await file.readAsBytes();

      //Creating File Model for Communication via API
      FileModel fileModel = FileModel(
          filePath: imagePath,
          fileName: fileName,
          keyNameToUpload: 'filename',
          fileBytes: uint8List);

      final dynamic response = await repository.uploadSingleSelfie(fileModel);

      SinglePhotoUploadResponseModel responseModel =
          SinglePhotoUploadResponseModel.fromJson(response);

      if (responseModel.code == responseSuccess) {
        arrSinglePhoto.clear();
        uploadedUrls[attributeCode] = responseModel.data!.url!;
        photoUrl.value = responseModel.data!.url!;
        arrSinglePhoto
            .assignAll(responseModel.data != null ? [responseModel.data!] : []);

        showLoadingIndicator.value = false;

      }
    } catch (e, st) {
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }
  }

  Future<void> uploadDocumentFile(String attributeCode, File file) async {
    try {
      showLoadingIndicator.value = true;

      String fileName = file.path.split('/').last;
      Uint8List fileBytes = await file.readAsBytes();

      // Debugging: Log file details
      print("Uploading file: $fileName, size: ${fileBytes.length} bytes");
      final header = String.fromCharCodes(fileBytes.take(4));
      print("File header: $header"); // Expect to see '%PDF'

      // Create FileModel for uploading
      FileModel fileModel = FileModel(
        filePath: file.path,
        fileName: fileName,
        keyNameToUpload: attributeCode,  // Use attributeCode as key
        fileBytes: fileBytes,
      );

      // Upload file via repository (replace with your actual upload logic)
      final dynamic response = await repository.uploadDocument(fileModel, attributeCode);

      print("Upload successful for $attributeCode: $response");

      if (response != null && response["code"] == 200 && response["data"] != null) {
        final String url = response["data"]["url"];

        uploadedUrls[attributeCode] = url;

        pdfUrl.value = url;
        photoUrl.value=url;
        if (!changedAttributes.contains(attributeCode)) {
          changedAttributes.add(attributeCode);
        }
        hasUnsavedChanges.value = true;
        // ✅ Store the PDF URL here
        print("Stored URL: $url");
        return;
      }
    } catch (e) {
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }finally{
      showLoadingIndicator.value = false;
    }
  }

  Future<void> downloadPdfFile(String urlString, BuildContext context) async {
    try {
      final Dio dio = Dio();

      // Get safe internal directory — no permissions required
      final Directory dir = await getApplicationDocumentsDirectory();

      // Create file name and full path
      String fileName = urlString.split('/').last;
      String filePath = '${dir.path}/$fileName';

      // Download to internal storage
      final response = await dio.download(urlString, filePath);

      final File downloadedFile = File(filePath);
      final bool fileExists = await downloadedFile.exists();

      if (fileExists) {
        print("✅ PDF downloaded at: $filePath");
        Utils.showToastMessage(message: 'PDF downloaded successfully.');

        // Open the file directly
        final result = await OpenFile.open(filePath);
        if (result.type != ResultType.done) {
          Utils.showToastMessage(
              message: "Failed to open PDF: ${result.message}");
        }
      } else {
        Utils.showToastMessage(message: 'Download failed. File not found.');
      }
    } catch (e) {
      print("❌ Error downloading PDF: $e");
      Utils.showToastMessage(message: "Error downloading PDF: $e");
    }
  }

  Future<void> pickFromCamera(String key) async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      File file = File(photo.path);
      _handlePickedFile(file, key);
    }
  }

  Future<void> pickFromGallery(String key) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      File file = File(image.path);
      _handlePickedFile(file, key);
    }
  }

  Future<void> pickPDF(String key, BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.single.path != null) {
      File file = File(result.files.single.path!);

      if (!file.path.toLowerCase().endsWith('.pdf')) {
        Utils.showToastMessage(message: 'Please select a valid PDF file.');
        return;
      }

      final bytes = await file.readAsBytes();
      final header = String.fromCharCodes(bytes.take(4));
      if (!header.contains("%PDF")) {
        Utils.showToastMessage(message: 'The file is not a valid PDF.');
        return;
      }

      _handlePickedFile(file, key);
    }
  }

  Future<void> _handlePickedFile(File file, String key) async{
    print('Picked file: ${file.path}');

    if (file.path.toLowerCase().endsWith('.pdf')) {
      uploadDocumentFile(key, file);
    } else {
      await uploadSingleSelfie(key,file.path);
      print('📥 uploadedUrls now contains: $uploadedUrls');
    }
    setPickedFile(key, file);
  }

  Future<void> documentLockerSaveData(
    List<Map<String, dynamic>> updatedAttributes) async {
    showLoadingIndicator.value = true;
    try {
      var data = {
        "attributes": updatedAttributes
      };
      final dynamic response = await repository.documentLockerSave(data: data);
      if (response != null && response["code"] == 200) {
        print("Save data success for all field");
        return;
      } else {
        print("Save data failed for $response");
      }
    } catch (e, st) {
      NetworkUtils().showAPIErrorMessage(
        error: e.toString(),
        showErrorMsg: true,
      );
    }finally{
      showLoadingIndicator.value = false;
    }
  }

  Future<void> getChildData(String parentId) async {
    await getDocumentLockerList();
    hasUnsavedChanges.value = false;
    print('document length:${documentList.length}');

    if (documentList.isNotEmpty) {
      for (int i = 0; i < documentList.length; i++) {
        List<ParentAttributes>? documentParent = documentList[i].parentAttributes;
        for (int j = 0; j < documentParent!.length; j++) {
          if (documentParent[j].id == parentId) {
            displayValue.value = documentParent[j].displayValue!;
            print(displayValue.value);
            documentChild.value = documentParent[j].childAttributes!;
            break;
          }
        }
      }
    }
    initializeSwitchStates(documentChild.length);

    for (int index = 0; index < documentChild.length; index++) {
      final attribute = documentChild[index];
      final dataType = attribute.dataType?.toUpperCase();
      final value = attribute.value ?? '';
      final code = attribute.attributeCode ?? 'field_$index';

      switch (dataType) {
        case 'STRING':
        case 'INTEGER':
        case 'DATE':
          getController(code).text = value;
          break;

        case 'BOOLEAN':
          bool boolValue = (value.toLowerCase() == 'true');
          if (index < switchStates.length) {
            switchStates[index].value = boolValue;
          }
          break;

        case 'ENUM':
          selectedEnumValues[index] = (attribute.value ?? '').obs;
          break;

      // For DOCUMENT_URL – handled later when displaying the widget
      }
    }
    refreshTrigger.value++; // To trigger UI rebuild
  }

  TextEditingController getController(String key) {
    if (!_controllers.containsKey(key)) {
      _controllers[key] = TextEditingController();
    }
    return _controllers[key]!;
  }

  FocusNode getFocusNode(String key) {
    if (!_focusNodes.containsKey(key)) {
      _focusNodes[key] = FocusNode();
    }
    return _focusNodes[key]!;
  }

  String? getLabelForAttributeCode(String? code) {
    if (code == null || documentChild.isEmpty) return null;

    for (final attr in documentChild) {
      final attrCode = attr.attributeCode?.trim().toLowerCase();
      final searchCode = code.trim().toLowerCase();

      if (attrCode == searchCode) {
        return attr.displayValue;
      }
    }
    print('No match found in documentChild for code: $code');
    return null;
  }

  Future<SaveResult> saveChanges(BuildContext context) async {
    // Validate STRING fields
    final hasStringValidation = documentChild.any((attribute) {
      return attribute.dataType?.toUpperCase() == 'STRING' && !isValid;
    });
    if (hasStringValidation) {
      final message = suggestionMessage.value.isNotEmpty
          ? suggestionMessage.value
          : 'Please correct the errors before saving.';
      return SaveResult(success: false, message: message);
    }

    // Collect only changed attributes
    final updatedAttributes = documentChild
        .where((attr) => changedAttributes.contains(attr.attributeCode))
        .toList();

    if (updatedAttributes.isNotEmpty) {
      // Collect new values for updated attributes
      List<Map<String, dynamic>> attributesToSave = [];
      String? displayValue;

      for (var attribute in updatedAttributes) {
        final code = attribute.attributeCode;
        final id = attribute.id;
        String? value;

        if (code == null || id == null) continue;

        switch (attribute.dataType?.toUpperCase()) {
          case 'STRING':
          case 'INTEGER':
          case 'DATE':
            value = getController(code).text;
            break;

          case 'BOOLEAN':
            int index = documentChild.indexOf(attribute);
            value = switchStates[index].value.toString();
            break;

          case 'DOCUMENT_URL':
            final file = pickedFiles[code];
            if (file != null && file.existsSync()) {
              try {
                await uploadDocumentFile(code, file);
                value = uploadedUrls[code] ?? '';
              } catch (e) {
                print("Failed to upload file for $code: $e");
                continue;
              }
            } else {
              value = attribute.value ?? '';
            }
            break;

          case 'ENUM':
            value = selectedEnumValues[documentChild.indexOf(attribute)]?.value ?? '';
            break;

          default:
            value = '';
        }

        if (value != attribute.value) {
          attributesToSave.add({
            'attribute_code': code,
            'id': id,
            'value': value,
          });
          displayValue = attribute.displayValue;
        }
      }

      if (attributesToSave.isNotEmpty) {
        print('display value: $displayValue');
        await documentLockerSaveData(attributesToSave);
        changedAttributes.clear();
        hasUnsavedChanges.value = false;
        return SaveResult(success: true, displayValue: displayValue);
      }
    }

    uploadedUrls.clear();

    return SaveResult(success: false, message: 'No changes to save.');
  }

}

class SaveResult {
  final bool success;
  final String? displayValue;
  final String message;

  SaveResult({
    required this.success,
    this.displayValue,
    this.message = '',
  });
}

