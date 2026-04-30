import 'dart:async';
import 'dart:io';
import '../constants/app_strings.dart';
import 'exceptions.dart';

class ErrorHandler {
  static Exception handle(dynamic error) {
    if (error is SocketException) {
      return NetworkException(AppStrings.noInternetConnection);
    } else if (error is TimeoutException) {
      return NetworkException(AppStrings.connectionTimeout);
    } else if (error is ServerException) {
      return error;
    } else if (error is FormatException) {
      return ServerException(AppStrings.invalidResponse);
    } else {
      return ServerException('${AppStrings.unexpectedError}: ${error.toString()}');
    }
  }

  static String getErrorMessage(dynamic error) {
    if (error is NetworkException) {
      return error.message;
    } else if (error is ServerException) {
      return error.message;
    } else {
      return AppStrings.somethingWentWrong;
    }
  }
}
