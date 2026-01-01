import 'package:fake_store_api/core/constants/api_endpoints.dart';
import 'package:fake_store_api/core/services/api_service.dart';
import 'package:fake_store_api/data/models/categories/categories_model.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';
import 'package:fake_store_api/data/repositories/home/home_service.dart';

class HomeRepo implements HomeService {
  final ApiService apiService;

  HomeRepo(this.apiService);

  @override
  Future<List<CategoriesResponse>> getCategories() async {
    final response = await apiService.get(ApiEndpoints.categories);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return (response.data as List)
          .map((e) => CategoriesResponse.fromJson(e))
          .toList();
    } else {
      throw Exception("Categories not found");
    }
  }

  @override
  Future<List<ProductsResponse>> getProducts() async {
    final response = await apiService.get(ApiEndpoints.products);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return (response.data as List)
          .map((e) => ProductsResponse.fromJson(e))
          .toList();
    } else {
      throw Exception("Products not found");
    }
  }
}
