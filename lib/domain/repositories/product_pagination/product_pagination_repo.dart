import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/product_pagination/product_pagination_service.dart';

class ProductPaginationRepo implements ProductPaginationService {
  final ApiService _apiService;

  ProductPaginationRepo(this._apiService);

  @override
  Future<List<ProductsResponse>> getProdutPagination({
    required int offset,
    required int limit,
  }) async {
    final response = await _apiService.get(
      ApiEndpoints.products,
      queryParams: {"offset": offset, "limit": limit},
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return (response.data as List)
          .map((e) => ProductsResponse.fromJson(e))
          .toList();
    } else {
      throw Exception("Error getting pagination");
    }
  }
}
