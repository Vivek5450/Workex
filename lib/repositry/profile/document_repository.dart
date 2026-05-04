
import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class DocumentRepository {

  Future<dynamic> getDocumentLocker()async{
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI(
      AppUrl.documentLocker,
    );
    return response;
  }


  Future<dynamic> uploadSingleSelfie(dynamic data) async {
    ApiManager apiService = await ApiManager.apiV2Instance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.uploadSingleSelfie,
      data: data,
      isFormData: true,
    );
    return response;
  }

  Future<dynamic> uploadDocument(dynamic data, String attributeCode) async {
    ApiManager apiService = await ApiManager.apiV2Instance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.uploadSingleSelfie, // 👉 Make sure this is defined in AppUrl
      data: data,
      isFormData: true,
    );
    return response;
  }

  Future<dynamic> documentLockerSave({
    required dynamic data,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.putAPI(
      url: AppUrl.documentLockerSave,
      data: data,
    );
    return response;
  }

}
