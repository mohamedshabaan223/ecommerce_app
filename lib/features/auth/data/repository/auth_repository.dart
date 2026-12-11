import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/error/error_handler.dart';
import 'package:ecommerce/core/error/failure.dart';
import 'package:ecommerce/features/auth/data/data_source/cache/auth_local_data_source.dart';
import 'package:ecommerce/features/auth/data/data_source/remote/auth_remote_data_soure.dart';
import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/models/user_model.dart';
import 'package:injectable/injectable.dart';
@singleton
class AuthRepository {
  final AuthRemoteDataSoure authRemoteDataSoure;
  final AuthLocalDataSource authLocalDataSource;

  const AuthRepository(
      {required this.authRemoteDataSoure, required this.authLocalDataSource});

  Future<Either<Failure, UserModel>> login(LoginRequest request) async {
    try {
      final response = await authRemoteDataSoure.login(request);
      await authLocalDataSource.saveToken(response.token!);
      return Right(response.user!);
    } on AppException catch (e) {
      return Left(Failure(message: e.message));
    }
  }
  Future<Either<Failure, UserModel>> register(RegisterRequest request) async {
    try {
      final response = await authRemoteDataSoure.register(request);
      await authLocalDataSource.saveToken(response.token!);
      return Right(response.user!);
    } on AppException catch (e) {
      return Left(Failure(message: e.message));
    }
  }
}
