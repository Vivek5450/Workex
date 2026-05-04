import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class SelfieRepository {


  Future<dynamic> uploadSingleSelfie(dynamic data) async {
    ApiManager apiService = await ApiManager.apiV2Instance;

    final dynamic response = await apiService.postAPI(
      url: AppUrl.uploadSingleSelfie,
      data: data,
      isFormData: true,
    );
    return response;
  }

  Future<dynamic> registerFace({
    required String? empId,
    dynamic data,
  }) async {
    ApiManager apiService = await ApiManager.hrmsApiInstance;

    final dynamic response = await apiService.postAPI(
        data: data,
        url: '${AppUrl.registerFace}$empId/register_face/'
    );
    return response;
  }

  Future<dynamic> deleteFace(dynamic id)async{
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.deleteAPI('${AppUrl.deleteFace}$id/remove_face/');
    return response;
  }
}