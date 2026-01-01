import 'package:fake_store_api/core/constants/storage_keys.dart';
import 'package:fake_store_api/core/helpers/screen_helper.dart';
import 'package:fake_store_api/core/services/shared_pref_service.dart';
import 'package:fake_store_api/data/repositories/login/login_service.dart';
import 'package:fake_store_api/presentation/bindings/home/home_binding.dart';
import 'package:fake_store_api/presentation/pages/home/home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final LoginService loginService;

  LoginController(this.loginService);

  final isLoading = false.obs;

  TextEditingController emailCtrl = .new();
  TextEditingController passCtrl = .new();

  Future<void> userLogin() async {
    if (emailCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      Get.snackbar("Error", "Email & Password required");
      return;
    }

    try {
      isLoading.value = true;

      final response = await loginService.userLogin(
        email: emailCtrl.text.trim(),
        password: passCtrl.text.trim(),
      );

      debugPrint(
        "AccessToken: ${response.accessToken} -- ${response.refreshToken}",
      );

      await SharedPref.save(
        key: StorageKeys.accessToken,
        value: response.accessToken,
      );

      await SharedPref.save(
        key: StorageKeys.refreshToken,
        value: response.refreshToken,
      );

      if (response.accessToken != null) {
        Screen.openAsNewPage(HomeView(), binding: HomeBinding());
      }

      Get.snackbar("Success", "Login successful");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    emailCtrl.dispose();
    passCtrl.dispose();
  }
}
