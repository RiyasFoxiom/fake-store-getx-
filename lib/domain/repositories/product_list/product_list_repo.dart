import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/product_list/product_list_service.dart';

class ProductListRepo implements ProductListService {
  final ApiService apiService;

  ProductListRepo(this.apiService);

  @override
  Future<List<ProductsResponse>> getCategoryProduct({
    required String id,
  }) async {
    final response = await apiService.get(
      "${ApiEndpoints.categories}/$id/${ApiEndpoints.products}",
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return (response.data as List)
          .map((e) => ProductsResponse.fromJson(e))
          .toList();
    } else {
      throw Exception("Product Getting Failed");
    }
  }
}
