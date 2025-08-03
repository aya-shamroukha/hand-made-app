// ignore_for_file: avoid_print
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hand_made_app/core/config/local_storage/shared_preferences.dart';
import 'package:hand_made_app/core/domin/model/auth_model/login_model.dart';
import 'package:hand_made_app/core/domin/model/auth_model/signup_model.dart';
import 'package:hand_made_app/core/domin/model/error_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/auth_model/reset_password_model.dart';

abstract class AuthService {
  Future<Either<ErrorModel, bool>> logOut();
  Future<Either<ErrorModel, bool>> signUp(SignUpModel signup);
  Future<Either<ErrorModel, bool>> logIn(LogInModel login);
  Future<Either<ErrorModel, bool>> sendEmail(SendEmailModel email);
  Future<Either<ErrorModel, bool>> sendCode(SendCodeModel code);
  Future<Either<ErrorModel, bool>> sendPassword(SendPasswordModel password);
}

class AuthServiceImpl extends AuthService {
  final Dio _dio;
  final String _baseUrl = 'http://159.198.75.161:1220/';

  AuthServiceImpl() : _dio = Dio() {
    _dio.options.sendTimeout = const Duration(seconds: 60);
    _dio.options.headers = {
      "Content-Type": "application/json",
      "Connection": "keep-alive",
    };
  }

  // Helper to handle Dio errors and return a consistent ErrorModel
  ErrorModel _handleDioError(DioException e) {
    String errorMessage;
    if (e.response != null) {
      // The server responded with an error.
      // A 400 Bad Request error often includes a message in the response body.
      print("Error response data: ${e.response?.data}");
      // Try to parse a specific message from the server response.
      // The key 'message' or 'error' might vary depending on your API.
      errorMessage = e.response?.data?['message'] ??
          e.response?.data?['error'] ??
          'An unknown error occurred.';
    } else {
      // Something happened in setting up or sending the request that triggered an Error
      errorMessage = e.message ?? 'A network error occurred.';
    }
    print("DioException: $errorMessage");
    return ErrorModel(message: errorMessage);
  }

  @override
  Future<Either<ErrorModel, bool>> logIn(LogInModel login) async {
    try {
      final response = await _dio.post(
        '${_baseUrl}customers/login',
        data: login.toJson(),
      );

      if (response.statusCode == 200) {
        print(response.data);
        await getIt
            .get<SharedPreferences>()
            .setString('token', response.data['token']);
        return const Right(true);
      } else {
        return Left(ErrorModel(
            message: 'Request failed with status: ${response.statusCode}.'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    }
  }

  @override
  Future<Either<ErrorModel, bool>> signUp(SignUpModel signup) async {
    try {
      final response = await _dio.post(
        '${_baseUrl}customers/register',
        data: signup.toJson(),
      );
      if (response.statusCode == 200) {
        print(response.data);
        await getIt
            .get<SharedPreferences>()
            .setString('token', response.data['token']);
        return const Right(true);
      } else {
        return Left(ErrorModel(
            message: 'Request failed with status: ${response.statusCode}.'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    }
  }

  @override
  Future<Either<ErrorModel, bool>> logOut() async {
    try {
      final response = await _dio.post(
        '${_baseUrl}customers/logout',
        options: Options(sendTimeout: const Duration(seconds: 60), headers: {
          "Authorization":
              "Token ${getIt.get<SharedPreferences>().getString('token')}"
        }),
      );
      if (response.statusCode == 200) {
        print(response.data);
        return const Right(true);
      } else {
        return Left(ErrorModel(
            message: 'Request failed with status: ${response.statusCode}.'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    }
  }

  @override
  Future<Either<ErrorModel, bool>> sendCode(SendCodeModel code) async {
    try {
      final response = await _dio.post(
        '${_baseUrl}reset/code',
        data: code.toJson(),
      );
      if (response.statusCode == 200) {
        print(response.data);
        return const Right(true);
      } else {
        return Left(ErrorModel(
            message: 'Request failed with status: ${response.statusCode}.'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    }
  }

  @override
  Future<Either<ErrorModel, bool>> sendEmail(SendEmailModel email) async {
    try {
      final response = await _dio.post(
        '${_baseUrl}reset/email',
        data: email.toJson(),
      );
      if (response.statusCode == 200) {
        print(response.data);
        return const Right(true);
      } else {
        return Left(ErrorModel(
            message: 'Request failed with status: ${response.statusCode}.'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    }
  }

  @override
  Future<Either<ErrorModel, bool>> sendPassword(
      SendPasswordModel password) async {
    try {
      final response = await _dio.post(
        '${_baseUrl}reset/password',
        data: password.toJson(),
      );
      if (response.statusCode == 200) {
        print(response.data);
        return const Right(true);
      } else {
        return Left(ErrorModel(
            message: 'Request failed with status: ${response.statusCode}.'));
      }
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    }
  }
}
