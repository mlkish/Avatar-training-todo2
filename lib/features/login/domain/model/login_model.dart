import 'package:todo/features/login/domain/model/user_data_model.dart';

class LoginModel {
  String token;
  UserDataModel userData;

  LoginModel({required this.token, required this.userData});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      token: json['data']['access_token'],
      userData: UserDataModel.fromJson(json['data']['user_data']),
    );
  }
}
