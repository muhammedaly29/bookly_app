import 'dart:io';

import 'package:dio/dio.dart';

abstract class Failure {
  final String errMessage;

  const Failure(this.errMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errMessage);

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure("Connection timeout with the server.");

      case DioExceptionType.sendTimeout:
        return ServerFailure(
            "Send timeout. Failed to send data to the server.");

      case DioExceptionType.receiveTimeout:
        return ServerFailure(
            "Receive timeout. Server took too long to respond.");

      case DioExceptionType.badCertificate:
        return ServerFailure("Invalid SSL certificate.");

      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
            dioException.response!.statusCode!, dioException.response!.data);

      case DioExceptionType.cancel:
        return ServerFailure("Request was cancelled.");

      case DioExceptionType.connectionError:
        return ServerFailure(
            "No internet connection. Please check your network.");

      case DioExceptionType.unknown:
        if (dioException.error is SocketException) {
          return ServerFailure(
              "No internet connection. Please check your network.");
        }
        return ServerFailure("Unexpected Error, Please try later!");
        

      }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(response['error']['message']);
    } else if (statusCode == 404) {
      return ServerFailure("Your request not found, Please try later!");
    } else if (statusCode == 500) {
      return ServerFailure("Internal server error. Please try again later.");
    } else {
      return ServerFailure("An unexpected error occurred. Please try again.");
    }
  }
}
