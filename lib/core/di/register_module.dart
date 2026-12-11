import 'package:dio/dio.dart';
import 'package:ecommerce/core/resources/app_constant.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => Dio(BaseOptions(baseUrl: ApiConstnat.baseUrl));

  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}
