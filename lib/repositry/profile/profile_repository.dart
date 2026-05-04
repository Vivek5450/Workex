import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';

class ProfileRepository {

  Future<dynamic> getGeLocation()async{
    ApiManager apiService = await ApiManager.hrmsApiInstance;
    final dynamic response = await apiService.getAPI(
      '${AppUrl.geofencingLocation}?page=1&page_size=15',
    );
    return response;
  }

}
