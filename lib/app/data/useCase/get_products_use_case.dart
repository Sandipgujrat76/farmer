
import '../models/amtpl_product_model.dart';
import '../services/product_service/product_list.dart';

class GetProductsUseCase {
  final ProductService _productService = ProductService();

  Future<List<AMTPLProduct>> call({int page = 0, int limit = 50}) async {
    final rawList = await _productService.fetchProducts(page: page, limit: limit);
    return AMTPLProduct.listFromJson(rawList);
  }
}
