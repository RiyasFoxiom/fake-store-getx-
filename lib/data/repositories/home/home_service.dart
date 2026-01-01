import 'package:fake_store_api/data/models/categories/categories_model.dart';
import 'package:fake_store_api/data/models/products/products_model.dart';

abstract class HomeService {
  Future<List<CategoriesResponse>> getCategories();
  Future<List<ProductsResponse>> getProducts();
}
