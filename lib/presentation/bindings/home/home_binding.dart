import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/repositories/home/home_service.dart';
import 'package:fake_store_api/data/repositories/user/user_service.dart';
import 'package:fake_store_api/domain/repositories/home/home_repo.dart';
import 'package:fake_store_api/presentation/controllers/home/home_controller.dart';
import 'package:get/get.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());

    Get.lazyPut<HomeService>(() => HomeRepo(Get.find<ApiService>()));

    Get.lazyPut(
      () => HomeController(Get.find<HomeService>(), Get.find<UserService>()),
    );
  }
}
