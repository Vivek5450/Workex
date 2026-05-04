import 'package:flutter/foundation.dart';
import 'package:workex_jobs_flutter/data/app_exception.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';

class NetworkUtils{
  String showAPIErrorMessage({
    required String error,
    bool showErrorMsg = true,
  }) {
    String errorMsgToDisplay = '';

    if (error == ErrorType.NO_INTERNET.toString()) {
      errorMsgToDisplay = 'No Internet Connection';
    } else if (error == ErrorType.SERVER_EXCEPTION.toString()) {
      errorMsgToDisplay =
      'Server Error. Please try again later.';
    } else if (error == ErrorType.REQUEST_TIMEOUT_EXCEPTION.toString()) {
      errorMsgToDisplay = 'Request Time Out,Please try again later';
    } else if (error == ErrorType.GENERAL.toString()) {
      errorMsgToDisplay = 'Something went,Please try again later';
    } else if (error == ErrorType.SERVER_DOWN_EXCEPTION.toString()) {
      errorMsgToDisplay = ErrorType.SERVER_DOWN_EXCEPTION.toString();
    } else if (error == ErrorType.INVALID_URL_EXCEPTION.toString()) {
      errorMsgToDisplay = 'Connection Error: Unable to reach the server.'
          ' Please check the server address and your internet connection, '
          'then try again.';
    } else {
      errorMsgToDisplay = error;
    }

    if (errorMsgToDisplay.isNotEmpty) {

      if(showErrorMsg){
        final String cleanedMessage =
        errorMsgToDisplay.replaceFirst('Exception: ', '');
        Utils.showToastMessage(message: cleanedMessage);
        print('Error $errorMsgToDisplay');
      }else{
        if(kDebugMode){
          print('Error $errorMsgToDisplay');
        }
      }

    }

    return errorMsgToDisplay;
  }
}