import 'package:fake_store_api/core/constants/app_fonts.dart';
import 'package:fake_store_api/core/utils/extensions/space_ext.dart';
import 'package:fake_store_api/presentation/controllers/login/login_controller.dart';
import 'package:fake_store_api/presentation/widgets/app_button.dart';
import 'package:fake_store_api/presentation/widgets/app_text.dart';
import 'package:fake_store_api/presentation/widgets/app_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: .symmetric(horizontal: 16),
        children: [
          45.hBox,
          AppText("Welcome\nBack!", size: 36, family: inter7Bold),
          36.hBox,
          AppTextField(
            hint: "Enter e-mail address",
            labelText: "E-mail",
            controller: controller.emailCtrl,
          ),
          AppTextField(
            hint: "Enter Password",
            labelText: "password",
            controller: controller.passCtrl,
          ),
          76.hBox,
          Obx(
            () => AppButton(
              text: "Login",
              isLoaderBtn: controller.isLoading.value,
              onPressed: () async {
                await controller.userLogin();
              },
            ),
          ),
        ],
      ),
    );
  }
}
