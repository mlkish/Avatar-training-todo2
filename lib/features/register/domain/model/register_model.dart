import 'package:todo/features/register/domain/model/user_data_model.dart';

class RegisterModel {
  String token;
  UserDataModel userData;

  RegisterModel({required this.token, required this.userData});

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      token: json['data']['access_token'],
      userData: UserDataModel.fromJson(json['data']['user_data']),
    );
  }
}
