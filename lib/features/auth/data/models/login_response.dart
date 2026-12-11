import 'package:ecommerce/features/auth/data/models/user_model.dart';
import 'package:flutter/foundation.dart';

@immutable
class LoginResponse {
  final String? message;
  final UserModel? user;
  final String? token;

  const LoginResponse({this.message, this.user, this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        message: json['message'] as String?,
        user: json['user'] == null
            ? null
            : UserModel.fromJson(json['user'] as Map<String, dynamic>),
        token: json['token'] as String?,
      );
}
