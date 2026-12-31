import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/routes/routes.dart';
import 'package:todo/features/register/data/data_source/register_data_source.dart';
import 'package:todo/features/register/data/request/register_request.dart';

class RegisterController extends GetxController {
  TextEditingController name = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController passwordConfirmation = TextEditingController();

  void register() async {
    try {
      debugPrint("Register");
      var result = await RegisterDataSource.registerApi(
        request: RegisterRequest(
          name: name.text,
          mobile: mobile.text,
          password: password.text,
          passwordConfirmation: passwordConfirmation.text,
          role: "user",
        ),
      );

      print(result.token);
      print(result.userData.name);
      Get.offNamed(Routes.login);
    } on DioException catch (e) {
      debugPrint("Error in register");
      debugPrint(e.response?.data.toString());
    }
  }

  void navigateToLogin() {
    Get.toNamed(Routes.login);
  }
}
