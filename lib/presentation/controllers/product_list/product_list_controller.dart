import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/product_list/product_list_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListController extends GetxController {
  final ProductListService _productListService;
  final String id;
  ProductListController(this._productListService, this.id);

  RxBool isLoading = false.obs;
  RxList<ProductsResponse> products = <ProductsResponse>[].obs;

  @override
  void onInit() {
    super.onInit();
    getCategoryProducts();
  }

  Future<void> getCategoryProducts() async {
    try {
      isLoading.value = true;
      final result = await _productListService.getCategoryProduct(id: id);
      products.assignAll(result);
    } catch (e) {
      debugPrint("Error $e");
    } finally {
      isLoading.value = false;
    }
  }
}
