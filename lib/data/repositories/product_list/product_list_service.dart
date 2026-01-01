import 'package:fake_store_api/data/models/products/products_model.dart';

abstract class ProductListService {
  Future<List<ProductsResponse>> getCategoryProduct({required String id});
}
