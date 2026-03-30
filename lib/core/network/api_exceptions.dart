// Custom API exceptions for error handling.

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException({required this.message, this.statusCode, this.data});

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}

class NetworkException extends ApiException {
  NetworkException({String? message})
    : super(message: message ?? 'No internet connection');
}

class ServerException extends ApiException {
  ServerException({String? message, int? statusCode, dynamic data})
    : super(
        message: message ?? 'Internal server error',
        statusCode: statusCode,
        data: data,
      );
}

class UnauthorizedException extends ApiException {
  UnauthorizedException({String? message, dynamic data})
    : super(
        message: message ?? 'Unauthorized access',
        statusCode: 401,
        data: data,
      );
}

class BadRequestException extends ApiException {
  BadRequestException({String? message, dynamic data})
    : super(message: message ?? 'Bad request', statusCode: 400, data: data);
}

class NotfoundException extends ApiException {
  NotfoundException({String? message, dynamic data})
    : super(
        message: message ?? 'Resource not found',
        statusCode: 404,
        data: data,
      );
}
