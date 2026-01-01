import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/repositories/product_pagination/product_pagination_service.dart';
import 'package:fake_store_api/domain/repositories/product_pagination/product_pagination_repo.dart';
import 'package:fake_store_api/presentation/controllers/product_pagination/product_pagination_controller.dart';
import 'package:get/get.dart';

class ProductPaginationBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());

    Get.lazyPut<ProductPaginationService>(
      () => ProductPaginationRepo(Get.find<ApiService>()),
    );

    Get.lazyPut<ProductPaginationController>(
      () => ProductPaginationController(Get.find<ProductPaginationService>()),
    );
  }
}
