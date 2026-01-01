import 'package:fake_store_api/core/constants/storage_keys.dart';
import 'package:fake_store_api/core/helpers/screen_helper.dart';
import 'package:fake_store_api/core/services/shared_pref_service.dart';
import 'package:fake_store_api/data/models/user/user_model.dart';
import 'package:fake_store_api/data/repositories/user/user_service.dart';
import 'package:fake_store_api/presentation/bindings/home/home_binding.dart';
import 'package:fake_store_api/presentation/bindings/login/login_binding.dart';
import 'package:fake_store_api/presentation/pages/auth/login/login_view.dart';
import 'package:fake_store_api/presentation/pages/home/home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final UserService _userService;

  SplashController(this._userService);

  final Rx<UserResponse> userProfile = UserResponse().obs;

  @override
  void onInit() async {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    await Future.delayed(const Duration(seconds: 2));
    await tokenValidation();
  }

  Future<void> tokenValidation() async {
    try {
      final String? accessToken = await SharedPref.getToken(
        StorageKeys.accessToken,
      );

      if (accessToken == null || accessToken.isEmpty) {
        _goToLogin();
        return;
      }

      final response = await _userService.checkUser();

      userProfile.value = response;

      _goToHome();
    } catch (e) {
      debugPrint("Token validation failed: $e");

      _goToLogin();
    }
  }

  void _goToHome() {
    Screen.openAsNewPage(HomeView(), binding: HomeBinding());
  }

  void _goToLogin() {
    Screen.openAsNewPage(LoginView(), binding: LoginBinding());
  }
}
