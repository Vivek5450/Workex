import 'dart:convert';

import 'package:dio/dio.dart' as http;
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/data/app_exception.dart';
import 'package:workex_jobs_flutter/data/network/base_api_service.dart';
import 'package:workex_jobs_flutter/data/network/token_interceptor.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/model/file_upload/file_model.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';
import 'package:http_parser/http_parser.dart'; // Import this for MediaType


/// API Manager to handle network requests with token authentication
class ApiManager extends BaseApiServices {
  static ApiManager? _apiV2Instance;
  static ApiManager? _apiHrmsInstance;
  static const int timeOutDuration = 40;


  final http.Dio _dio;
  UserPreferencesController userPreferences =
      Get.put(UserPreferencesController());

  ApiManager._internal(String? baseUrl, String? token)
      : _dio = http.Dio(http.BaseOptions(
          baseUrl: baseUrl ?? AppUrl.baseUrl,
          connectTimeout:  const Duration(seconds: timeOutDuration),
          receiveTimeout: const Duration(seconds: timeOutDuration),
          headers: {
            'Accept-Encoding': 'gzip, deflate',
            'Source': AppConstant.appSource,
            'Device': AppConstant.appDevice,
            'App-Version': AppConstant.appVersion, // Needs to pass dynamic
            'User-Agent': 'user_agent',
            'Language': 'en', // Needs to pass dynamic
          },
        )) {
    _dio.interceptors.add(TokenInterceptor());
  }

  /// Singleton instance for V2 API
  static Future<ApiManager> get apiV2Instance async {
    _apiV2Instance ??=
        ApiManager._internal(null, await TokenStorage().getToken());
    return _apiV2Instance!;
  }

  /// Singleton instance for HRMS API
  static Future<ApiManager> get hrmsApiInstance async {
    _apiHrmsInstance ??= ApiManager._internal(
        AppUrl.hrmsBaseUrl, await TokenStorage().getSmeUserToken());
    return _apiHrmsInstance!;
  }

  http.Dio get client => _dio;

  @override
  Future<dynamic> getAPI(String url) async {
    dynamic responseJson;
    try {
      http.Response response = await _dio.get(url);
      responseJson = returnResponse(response);
    } on http.DioException catch (error) {
      await onDioException(error);
    }

    return responseJson;
  }

  @override
  Future<dynamic> postAPI({
    required dynamic data,
    required String url,
    bool isFormData = false,
    Map<String, dynamic>? formDataValue,
  }) async {
    dynamic responseJson;

    if (isFormData) {
      http.FormData? formData;

      if (data is FileModel && data.fileName != null && data.fileName != null) {

        String mimeType = 'image/jpeg'; // Default to JPEG
        if (data.fileName!.toLowerCase().endsWith('.png')) {
          mimeType = 'image/png';
        } else if (data.fileName!.toLowerCase().endsWith('.jpg')) {
          mimeType = 'image/jpeg';
        } else if (data.fileName!.toLowerCase().endsWith('.jpeg')) {
          mimeType = 'image/jpeg';
        } else if (data.fileName!.toLowerCase().endsWith('.pdf')){
          mimeType = 'application/pdf';
        }

        // Split MIME type (image/jpeg → type: image, subtype: jpeg)
        List<String> mimeParts = mimeType.split('/');

        formData = http.FormData.fromMap({
          data.keyNameToUpload ?? 'file': http.MultipartFile.fromBytes(
            data.fileBytes!,
            filename: data.fileName!,
            contentType: MediaType(mimeParts[0], mimeParts[1]),
          ),
          ...?formDataValue,
        });
      } else {
        formData = http.FormData.fromMap({...?formDataValue});
      }

      final http.Response response = await _dio.post(
        url,
        data: formData,
      );
      responseJson = returnResponse(response);
    } else {
      try {
        http.Response response = await _dio.post(url, data: data);
        responseJson = returnResponse(response);
      } on http.DioException catch (error) {
        await onDioException(error);
      }
    }

    return responseJson;
  }

  @override
  Future putAPI({required data, required String url}) async {
    dynamic responseJson;
    try {
      http.Response response = await _dio.put(url, data: data);
      responseJson = returnResponse(response);
    } on http.DioException catch (error) {
      await onDioException(error);
    }
    return responseJson;
  }

  @override
  Future<dynamic> patchAPI({required dynamic data, required String url}) async {
    dynamic responseJson;
    try {
      http.Response response = await _dio.patch(url, data: data);
      responseJson = returnResponse(response);
    } on http.DioException catch (error) {
      await onDioException(error);
    }
    return responseJson;
  }

  @override
  Future<dynamic> deleteAPI(String url) async {
    dynamic responseJson;
    try {
      http.Response response = await _dio.delete(url);
      responseJson = returnResponse(response);
    } on http.DioException catch (error) {
      await onDioException(error);
    }
    return responseJson;
  }

  Future<void> onDioException(http.DioException error) async {
    switch (error.type) {
      case http.DioExceptionType.connectionError:
        final bool isOnline = await userPreferences.lookUpGoogle();
        if (isOnline) {
          throw InvalidURLException('');
        } else {
          throw InternetException('');
        }
      case http.DioExceptionType.sendTimeout:
      case http.DioExceptionType.receiveTimeout:
        final bool isOnline = await userPreferences.lookUpGoogle();
        if (isOnline) {
          throw ServerException('');
        } else {
          throw RequestTimeOutException('');
        }
      case http.DioExceptionType.connectionTimeout:
      case http.DioExceptionType.badResponse:
        if (error.response?.statusCode == 401 ||
            error.response?.statusCode == 403) {
          userPreferences.doLogout();
        } else if (error.response?.statusCode == 400) {
          print('${error.response}');
        } else if (error.response?.statusCode == 503) {
          // await userPreferences.setOffLineText(value: error.response?.data);
          throw ServerOfflineException('');
        } else {
          throw ServerException(error.message);
        }

      default:
        throw Exception(ErrorType.GENERAL.toString());
    }
  }

  dynamic returnResponse(http.Response<dynamic> response) {
    switch (response.statusCode) {
      case 200:
      case 201:
      case 204:
        final dynamic responseJson = jsonDecode(jsonEncode(response.data));
        return responseJson;
      case 400:
        final dynamic responseJson = jsonDecode(jsonEncode(response.data));
        return responseJson;
      case 401:
        throw UnAuthorizedException('');
      default:
        throw FetchDataException('');
    }
  }
}
