import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/repositories/product_list/product_list_service.dart';
import 'package:fake_store_api/domain/repositories/product_list/product_list_repo.dart';
import 'package:fake_store_api/presentation/controllers/product_list/product_list_controller.dart';
import 'package:get/get.dart';

class ProductListBinding implements Bindings {
  final String id;
  ProductListBinding(this.id);

  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());

    Get.lazyPut<ProductListService>(
      () => ProductListRepo(Get.find<ApiService>()),
    );

    Get.lazyPut<ProductListController>(
      () => ProductListController(Get.find<ProductListService>(), id),
    );
  }
}
