import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/product_pagination/product_pagination_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductPaginationController extends GetxController {
  final ProductPaginationService _productPaginationService;

  ProductPaginationController(this._productPaginationService);

  RxList<ProductsResponse> products = <ProductsResponse>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;
  final RxBool hasMore = true.obs;

  int _page = 0;
  final int _limit = 10;

  @override
  void onInit() {
    super.onInit();
    getProductPagination();
  }

  Future<void> getProductPagination() async {
    if (isLoading.value) return;
    try {
      isLoading.value = true;
      final result = await _productPaginationService.getProdutPagination(
        offset: _page * _limit,
        limit: _limit,
      );

      products.assignAll(result);
      hasMore.value = result.length == _limit;
    } catch (e) {
      debugPrint("error $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isMoreLoading.value || !hasMore.value) return;
    try {
      isMoreLoading.value = true;
      _page++;

      final result = await _productPaginationService.getProdutPagination(
        offset: _page * _limit,
        limit: _limit,
      );

      if (result.isEmpty) {
        hasMore.value = false;
      } else {
        products.addAll(result);
      }
    } catch (e) {
      debugPrint("Load more error: $e");
    } finally {
      isMoreLoading.value = false;
    }
  }
}
