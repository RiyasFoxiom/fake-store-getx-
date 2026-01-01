import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/single_product/single_product_service.dart';

class SingleProductRepo implements SingleProductService {
  final ApiService apiService;

  SingleProductRepo(this.apiService);

  @override
  Future<ProductsResponse> getSingleProduct({required String prdId}) async {
    final response = await apiService.get("${ApiEndpoints.products}/$prdId");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return ProductsResponse.fromJson(response.data);
    } else {
      throw Exception("Single Product Getting Failed");
    }
  }

  @override
  Future<List<ProductsResponse>> getRelatedProducts({
    required String prdId,
  }) async {
    final response = await apiService.get(
      "${ApiEndpoints.products}/$prdId/${ApiEndpoints.related}",
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return (response.data as List)
          .map((e) => ProductsResponse.fromJson(e))
          .toList();
    } else {
      throw Exception("Ralated Product Error");
    }
  }
}
