import 'package:fake_store_api/data/models/products/products_model.dart';

abstract class SingleProductService {
  Future<ProductsResponse> getSingleProduct({required String prdId});

  Future<List<ProductsResponse>> getRelatedProducts({required String prdId});
}
