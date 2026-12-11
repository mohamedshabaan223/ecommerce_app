import 'package:ecommerce/core/error/error_handler.dart';
import 'package:ecommerce/core/resources/app_constant.dart';
import 'package:ecommerce/features/auth/data/data_source/cache/auth_local_data_source.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Singleton(as:AuthLocalDataSource)
class AuthLocalDataSourceImpl extends AuthLocalDataSource {
  final SharedPreferences sharedPref;

  AuthLocalDataSourceImpl({required this.sharedPref});
  @override
  String? getToken() {
    try {
      return sharedPref.getString(CacheConstant.token);
    } catch (exception) {
      throw const LocalException(message: 'Failed To Get Token');
    }
  }

  @override
  Future<void> saveToken(String token) async {
    try {
      await sharedPref.setString(CacheConstant.token, token);
    } catch (exception) {
      throw const LocalException(message: 'Failed To Save Token');
    }
  }
}
