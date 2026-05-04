import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class RetryTokenInterceptor extends Interceptor {
  @override
  Future<void> onRequest(RequestOptions options,
      RequestInterceptorHandler handler) async {
    String? finalToken;

    if (kDebugMode) {
      print('REQUEST[${options.method}] => PATH: ${options.uri}');
      print('Token => Bearer $finalToken');
      print('Headers:${options.headers}');
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      print('🔁 Token Invalid :: ${err.requestOptions}');
    }

    @override
    void onResponse(Response response, ResponseInterceptorHandler handler) {
      if (kDebugMode) {
        print(
          'RESPONSE[${response.statusCode}] <= PATH: ${response.requestOptions
              .uri}\nDATA: ${response.data}',
        );
      }
      handler.next(response);
    }
  }
}
