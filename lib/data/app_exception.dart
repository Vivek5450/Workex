enum ErrorType {
  NO_INTERNET,
  REQUEST_TIMEOUT_EXCEPTION,
  SERVER_EXCEPTION,
  GENERAL,
  SERVER_DOWN_EXCEPTION,
  INVALID_URL_EXCEPTION,
}

class AppExceptions implements Exception {
  AppExceptions([this._message, this._prefix]);

  final dynamic _message;
  final dynamic _prefix;

  @override
  String toString() {
    return '$_prefix$_message';
  }
}

class InternetException extends AppExceptions {
  InternetException([String? message])
      : super(message, ErrorType.NO_INTERNET.toString());
}

class RequestTimeOutException extends AppExceptions {
  RequestTimeOutException([String? message])
      : super(message, ErrorType.REQUEST_TIMEOUT_EXCEPTION.toString());
}

class ServerException extends AppExceptions {
  ServerException([String? message])
      : super(message, ErrorType.SERVER_EXCEPTION.toString());
}

class InvalidURLException extends AppExceptions {
  InvalidURLException([String? message])
      : super(message, ErrorType.INVALID_URL_EXCEPTION);
}

class FetchDataException extends AppExceptions {
  FetchDataException([String? message])
      : super(message, 'Error occurred while communicating with server');
}

class UnAuthorizedException extends AppExceptions {
  UnAuthorizedException([String? message])
      : super(message, 'UnAuthorized User Exception');
}

class ServerOfflineException extends AppExceptions {
  ServerOfflineException([String? message])
      : super(message, ErrorType.SERVER_DOWN_EXCEPTION.toString());
}
