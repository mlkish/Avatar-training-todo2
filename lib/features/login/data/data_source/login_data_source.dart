import 'package:dio/dio.dart';
import 'package:todo/constants/request_constants/request_constants.dart';
import 'package:todo/constants/request_constants/request_constants_endpoints.dart';
import 'package:todo/core/network/dio_interceptor.dart';
import 'package:todo/features/login/data/request/login_request.dart';
import 'package:todo/features/login/domain/model/login_model.dart';

class LoginDataSource {
  static Future<LoginModel> loginApi({required LoginRequest request}) async {
    Dio dio = await DioFactory().getDio();

    var response = await dio.post(
      RequestConstantsEndpoints.login,
      data: {
        RequestConstants.mobile: request.mobile,
        RequestConstants.password: request.password,
      },
    );
    return LoginModel.fromJson(response.data);
  }
}
