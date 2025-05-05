import 'package:dio/dio.dart';

abstract class Failure {
  final String errorMessage;

  Failure(this.errorMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errorMessage);

  factory ServerFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(
          'Connection Timeout With Api Sever, please check your internet connection',
        );
      case DioExceptionType.sendTimeout:
        return ServerFailure('Send Timeout With Api Sever');

      case DioExceptionType.receiveTimeout:
        return ServerFailure('Receive Timeout With Api Sever');
      case DioExceptionType.badCertificate:
        return ServerFailure(
          'Invalid Certificate, please check your connection or the server configuration',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioError.response!.statusCode!,
          dioError.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure('Request Cancelled, please try again');
      case DioExceptionType.connectionError:
        return ServerFailure(
          'Connection Error, please check your internet connection',
        );
      case DioExceptionType.unknown:
        return ServerFailure(
          'An unknown error occurred, please try again later',
        );
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(response['error']['message']);
    } else if (statusCode == 404) {
      return ServerFailure('your Resquest not found, play try later!');
    } else if (statusCode == 500) {
      return ServerFailure('Internet Server Error, play try later!');
    } else {
      return ServerFailure('Oops there was an Error, play try again');
    }
  }
}
