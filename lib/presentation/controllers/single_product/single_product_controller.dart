import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/single_product/single_product_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleProductController extends GetxController {
  final SingleProductService _singleProductService;
  final String prdId;
  SingleProductController(this._singleProductService, this.prdId);

  RxBool isLoading = false.obs;
  RxBool isError = false.obs;

  Rxn<ProductsResponse> product = Rxn<ProductsResponse>();
  RxList<ProductsResponse> relatedProducts = <ProductsResponse>[].obs;

  @override
  void onInit() {
    super.onInit();
    getSingleProduct();
    getRelatedProducts();
  }

  Future<void> getSingleProduct() async {
    try {
      isLoading.value = true;

      final result = await _singleProductService.getSingleProduct(prdId: prdId);

      product.value = result;
    } catch (e) {
      isError.value = true;
      debugPrint("Error $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getRelatedProducts() async {
    try {
      final result = await _singleProductService.getRelatedProducts(
        prdId: prdId,
      );
      relatedProducts.assignAll(result);
    } catch (e) {
      debugPrint("error $e");
    } finally {}
  }
}
