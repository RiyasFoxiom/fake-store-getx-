import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/repositories/login/login_service.dart';
import 'package:fake_store_api/domain/repositories/login/login_repo.dart';
import 'package:fake_store_api/presentation/controllers/login/login_controller.dart';
import 'package:get/get.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());

    Get.lazyPut<LoginService>(() => LoginRepo(Get.find<ApiService>()));

    Get.lazyPut<LoginController>(
      () => LoginController(Get.find<LoginService>()),
    );
  }
}
