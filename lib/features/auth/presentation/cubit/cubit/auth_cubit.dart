import 'package:ecommerce/features/auth/data/models/login_request.dart';
import 'package:ecommerce/features/auth/data/models/register_request.dart';
import 'package:ecommerce/features/auth/data/repository/auth_repository.dart';
import 'package:ecommerce/features/auth/presentation/cubit/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authRepository) : super(AuthInitial());
  final AuthRepository authRepository;

  Future<void> login(LoginRequest request) async {
    emit(AuthLoadingState());
    final response = await authRepository.login(request);
    response.fold(
      (error) => emit(AuthErrorState(errorMessage: error.message)),
      (user) => emit(AuthSuccessState()),
    );
  }

  Future<void> register(RegisterRequest request) async {
    emit(AuthLoadingState());
    final response = await authRepository.register(request);
    response.fold(
      (error) => emit(AuthErrorState(errorMessage: error.message)),
      (user) => emit(AuthSuccessState()),
    );
  }
}
