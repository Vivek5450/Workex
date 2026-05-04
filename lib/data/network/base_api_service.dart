abstract class BaseApiServices {
  Future<dynamic> getAPI(String url);

  Future<dynamic> postAPI({
    required dynamic data,
    required String url,
  });

  Future<dynamic> patchAPI({
    required dynamic data,
    required String url,
  });

  Future<dynamic> putAPI({
    required dynamic data,
    required String url,
  });

  Future<dynamic> deleteAPI(
    String url,
  );
}
