import 'dart:async';

import 'package:fake_store_api/data/models/categories/categories_model.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/models/user/user_model.dart';
import 'package:fake_store_api/data/repositories/home/home_service.dart';
import 'package:fake_store_api/data/repositories/user/user_service.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final HomeService _homeService;
  final UserService _userService;

  HomeController(this._homeService, this._userService);

  final Rx<UserResponse> userProfile = UserResponse().obs;

  final RxList<CategoriesResponse> categories = <CategoriesResponse>[].obs;
  final RxList<ProductsResponse> proudcts = <ProductsResponse>[].obs;

  RxBool isLoading = false.obs;

  RxBool prdIsLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // _splashController = Get.find<SplashController>();

    // user = _splashController.;

    getUser();

    getCategories();

    getProducts();

    // debugPrint("user ${user.name}");
  }

  Future<void> getUser() async {
    final response = await _userService.checkUser();

    userProfile.value = response;
  }

  Future<void> getCategories() async {
    try {
      isLoading.value = true;

      final response = await _homeService.getCategories();

      categories.assignAll(response);
    } catch (e) {
      debugPrint("error $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getProducts() async {
    try {
      prdIsLoading.value = true;

      final result = await _homeService.getProducts();

      proudcts.assignAll(result);
    } catch (e) {
      debugPrint("Error $e");
    } finally {
      prdIsLoading.value = false;
    }
  }
}
