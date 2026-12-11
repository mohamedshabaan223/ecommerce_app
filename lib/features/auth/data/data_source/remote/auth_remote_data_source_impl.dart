import 'package:dio/dio.dart';
import 'package:ecommerce/core/error/error_handler.dart';
import 'package:ecommerce/core/resources/app_constant.dart';
import 'package:ecommerce/features/auth/data/data_source/remote/auth_remote_data_soure.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/login_response.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/register_response.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: AuthRemoteDataSoure)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSoure {
  final Dio dio;

  const AuthRemoteDataSourceImpl({required this.dio});
  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response =
          await dio.post(ApiConstnat.loginEndPoint, data: request.toJson());
      return LoginResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'Failed To Login');
    }
  }

  @override
  Future<RegisterResponse> register(RegisterRequest request) async {
    try {
      final response =
          await dio.post(ApiConstnat.registerEndPoint, data: request.toJson());
      return RegisterResponse.fromJson(response.data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'Failed To Register');
    }
  }
}
