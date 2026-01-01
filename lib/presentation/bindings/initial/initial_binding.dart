import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/repositories/user/user_service.dart';
import 'package:fake_store_api/domain/repositories/user/user_repo.dart';
import 'package:fake_store_api/presentation/controllers/splash/splash_controller.dart';
import 'package:get/get.dart';

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());

    Get.lazyPut<UserService>(() => UserRepo(Get.find<ApiService>()));

    Get.put(SplashController(Get.find<UserService>()), permanent: true);
  }
}
