import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_navigation/get_navigation.dart';
import 'package:workex_jobs_flutter/data/network/api_manger.dart';
import 'package:workex_jobs_flutter/data/network/retry_token_interceptor.dart';
import 'package:workex_jobs_flutter/data/response/status.dart';
import 'package:workex_jobs_flutter/data/response/token_storage.dart';
import 'package:workex_jobs_flutter/pages/no_internet_screen.dart';
import 'package:workex_jobs_flutter/res/app_constant.dart';
import 'package:workex_jobs_flutter/res/app_url/app_url.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class TokenInterceptor extends Interceptor {

  final Dio _tokenDio = Dio(); // Separate Dio instance for refresh token call
  bool _isRefreshing = false;
  final List<Function()> _retryQueue = [];

  @override
  Future<void> onRequest(RequestOptions options,
      RequestInterceptorHandler handler) async {
    String? finalToken;

    if (options.extra.containsKey('customToken')) {
      finalToken = options.extra['customToken'];
    } else {
      finalToken = await TokenStorage().getToken() ??
          await TokenStorage().getTempUserToken();
    }

    if (options.baseUrl.contains(AppUrl.hrmsBaseUrl) &&
        await TokenStorage().getSmeUserToken() != null) {
      finalToken = await TokenStorage().getSmeUserToken();
    }

    List<String> marketplacePaths = [
      "v1/users/user_boot/login_hr_market_place_company_v2/",
      "v1/users/marketplace_user_attribute/fetch_all_attributes_for_user/",
      "v1/users/marketplace_user_attribute/bulk_update_attribute/",
      "v1/users/marketplace_user_attribute/fetch_all_pending_attributes/",
      "v1/users/marketplace_user_attribute/bulk_remove_document_attribute/",
      "v1/employee/sme_employee/employment_history/",
      "v1/users/user_boot/list_user_roles_using_marketplace_token/",
      "v1/users/user_boot/switch_user_token_by_marketplace_token/",
      "update_employee_request_marketplace_token/"
    ];

    if (marketplacePaths.any((path) => options.path.contains(path))) {
      finalToken = await TokenStorage().getToken();
    }

    List<String> tempTokenPaths = [
      "v1/users/user_boot/check_for_user_role_status_v2/",
      "v1/users/user_boot/login_business_role_selected/",
      "v1/users/user_boot/login_role_selected/",
      "update_employee_request/",
      "v1/users/user_boot/get_last_login_role/"
    ];

    if (tempTokenPaths.any((path) => options.path.contains(path))) {
      finalToken = await TokenStorage().getTempUserToken();
    }

    if (options.path.contains("v1/users/equal_internal/equal_initial/")) {
      finalToken = await TokenStorage().getHRMSInternalToken();
    }

    if (finalToken != null) {
      options.headers['Authorization'] = 'Bearer $finalToken';
    }

    if (kDebugMode) {
      print('REQUEST[${options.method}] => PATH: ${options.uri}');
      print('Token => Bearer $finalToken');
      print('Headers:${options.headers}');
    }

    handler.next(options);
  }

  @override
    void onError(DioException err, ErrorInterceptorHandler handler) async {

      final request = err.requestOptions;

      // Check if it's a 401 error
      if (err.response?.statusCode == 401 && !_isRefreshing) {
        _isRefreshing = true;

        print('🔁 Token expired, attempting to refresh token');

        final isHrmsApi = request.baseUrl.contains(AppUrl.hrmsBaseUrl);
        final token = await _refreshToken(isHrmsApi);

        if (token != null) {
          print('🔑 Got refreshed token: $token');

          // Rebuild headers with new token
          final updatedHeaders = Map<String, dynamic>.from(request.headers);
          updatedHeaders['Authorization'] = 'Bearer $token';

          final newRequestOptions = request.copyWith(
            headers: updatedHeaders,
          );

          try {
            // Use fresh Dio for the retried request to avoid interceptor loop
            final dio = Dio();
            dio.interceptors.add(RetryTokenInterceptor());
            final response = await dio.fetch(newRequestOptions);
            print('✅ Retried request successful');
            handler.resolve(response);
            return;
          } catch (e, stack) {
            Utils.signOut();
            print('❌ Retried request failed: $e\n$stack');
          }
        } else {
          print('❌ Token refresh failed. Logging out...');
          Utils.signOut();
        }
      } else if(err.type == DioExceptionType.connectionError ||
          err.type == DioExceptionType.sendTimeout    ||
          err.type == DioExceptionType.receiveTimeout ||
          err.type == DioExceptionType.connectionTimeout ){
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // no need to check Get.currentRoute here—Get.to will stack‑up only once
          Get.to(() => const NoInternetScreen());
        });
      }
      handler.next(err);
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
  Future<String?> _refreshToken(bool isHrmsApi) async {
    try {
      Dio dio = Dio();
      String refreshUrl = isHrmsApi
          ? AppUrl.hrmsBaseUrl + AppUrl.hrmsRefreshURL
          : AppUrl.baseUrl + AppUrl.refreshURL;

      String? finalRefreshToken = isHrmsApi
          ? await TokenStorage.getSmeRefreshToken()
          : await TokenStorage.getRefreshToken();

      Response response = await dio.get(
        refreshUrl,
        options: Options(headers: {
          'Authorization': 'Bearer $finalRefreshToken',
          'Source': AppConstant.appSource,
          'App-Version': AppConstant.appVersion,
          'User-Agent': 'user_agent',
        }),
      );

      if (response.statusCode == 200 &&
          response.data['code'] == responseSuccess) {
        String newToken = response.data['data']['access_token'];
        if (isHrmsApi) {
          await TokenStorage.setSmeUserToken(newToken);
          if (response.data['data'].containsKey('refresh_token')) {
            await TokenStorage.setSmeRefreshToken(
                response.data['data']['refresh_token']);
          }
        } else {
          await TokenStorage.setToken(newToken);
          if (response.data['data'].containsKey('refresh_token')) {
            await TokenStorage.setRefreshToken(
                response.data['data']['refresh_token']);
          }
        }

        await _refreshAlternateToken(!isHrmsApi);
        return newToken;
      }
    } catch (e) {
      print("❌ Token refresh failed: $e");
      Utils.signOut();
    }
    return null;
  }

  Future<void> _refreshAlternateToken(bool isHrmsApi) async {
    try {
      Dio dio = Dio();
      String refreshUrl = isHrmsApi
          ? AppUrl.hrmsBaseUrl + AppUrl.hrmsRefreshURL
          : AppUrl.baseUrl + AppUrl.refreshURL;

      String? finalRefreshToken = isHrmsApi
          ? await TokenStorage.getSmeRefreshToken()
          : await TokenStorage.getRefreshToken();

      Response response = await dio.get(
        refreshUrl,
        options: Options(headers: {
          'Authorization': 'Bearer $finalRefreshToken',
          'Source': AppConstant.appSource,
          'App-Version': AppConstant.appVersion,
          'User-Agent': 'user_agent',
        }),
      );

      if (response.statusCode == 200 &&
          response.data['code'] == responseSuccess) {
        String newToken = response.data['data']['access_token'];
        if (isHrmsApi) {
          await TokenStorage.setSmeUserToken(newToken);
          if (response.data['data'].containsKey('refresh_token')) {
            await TokenStorage.setSmeRefreshToken(
                response.data['data']['refresh_token']);
          }
        } else {
          await TokenStorage.setToken(newToken);
          if (response.data['data'].containsKey('refresh_token')) {
            await TokenStorage.setRefreshToken(
                response.data['data']['refresh_token']);
          }
        }
      }
    } catch (e) {
      print('❌ Alternate token refresh failed: $e');
    }
  }
}
