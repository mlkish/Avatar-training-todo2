import 'package:dio/dio.dart';
import 'package:todo/constants/request_constants/request_constants.dart';
import 'package:todo/constants/request_constants/request_constants_endpoints.dart';
import 'package:todo/core/network/dio_interceptor.dart';
import 'package:todo/features/register/data/request/register_request.dart';
import 'package:todo/features/register/domain/model/register_model.dart';

class RegisterDataSource {
  static Future<RegisterModel> registerApi({
    required RegisterRequest request,
  }) async {
    Dio dio = await DioFactory().getDio();

    var response = await dio.post(
      RequestConstantsEndpoints.register,
      data: {
        RequestConstants.name: request.name,
        RequestConstants.mobile: request.mobile,
        RequestConstants.password: request.password,
        RequestConstants.passwordConfirmation: request.passwordConfirmation,
        RequestConstants.role: request.role,
      },
    );
    return RegisterModel.fromJson(response.data);
  }
}
