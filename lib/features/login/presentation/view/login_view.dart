import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_strings.dart';
import 'package:todo/core/widgets/auth_widgets.dart';
import 'package:todo/core/widgets/main_button.dart';
import 'package:todo/core/widgets/text_field.dart';
import 'package:todo/features/login/presentation/controller/login_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ManagerColors.backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: AuthCard(
              title: ManagerStrings.login,
              children: [
                GetBuilder<LoginController>(
                  init: LoginController(),
                  builder: (controller) => Column(
                    children: [
                      MainTextField(
                        controller: controller.mobile,
                        hint: ManagerStrings.mobile,
                        label: ManagerStrings.mobile,
                        keyboardType: TextInputType.phone,
                        prefixIcon: const Icon(Icons.phone_outlined),
                      ),
                      const SizedBox(height: 16),
                      MainTextField(
                        controller: controller.password,
                        hint: ManagerStrings.password,
                        label: ManagerStrings.password,
                        obscureText: true,
                        prefixIcon: const Icon(Icons.lock_outline),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: MainButton(
                          onPressed: controller.login,
                          title: ManagerStrings.login,
                          height: 48,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AuthLink(
                        prompt: ManagerStrings.dontHaveAccount,
                        action: ManagerStrings.registerNow,
                        onTap: controller.navigateToRegister,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
