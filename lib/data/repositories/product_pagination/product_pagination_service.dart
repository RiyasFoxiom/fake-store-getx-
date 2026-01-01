import 'package:fake_store_api/data/models/products/products_model.dart';

abstract class ProductPaginationService {
  Future<List<ProductsResponse>> getProdutPagination({
    required int offset,
    required int limit,
  });
}
