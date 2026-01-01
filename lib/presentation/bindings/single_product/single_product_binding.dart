import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/repositories/single_product/single_product_service.dart';
import 'package:fake_store_api/domain/repositories/single_product/single_product_repo.dart';
import 'package:fake_store_api/presentation/controllers/single_product/single_product_controller.dart';
import 'package:get/get.dart';

class SingleProductBinding implements Bindings {
  final String prdId;

  SingleProductBinding(this.prdId);

  @override
  void dependencies() {
    Get.lazyPut<ApiService>(() => ApiService());

    Get.lazyPut<SingleProductService>(
      () => SingleProductRepo(Get.find<ApiService>()),
    );

    Get.lazyPut<SingleProductController>(
      () => SingleProductController(Get.find<SingleProductService>(), prdId),
    );
  }
}
