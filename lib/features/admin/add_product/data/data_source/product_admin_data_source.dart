import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/add_product/data/models/create_product_request_body.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/admin/add_product/data/models/update_product_request_body.dart';

class ProductAdminDataSource {
  const ProductAdminDataSource(this._api);

  final ApiService _api;

  Future<GetAllProductResponse> getAllProducts() => _api.getAllProducts();

  Future<void> deleteProduct(String id) => _api.deleteProduct(id);

  Future<void> updateProduct(UpdateProductRequestBody body) =>
      _api.updateProduct(body);

  Future<void> createProduct(CreateProductRequestBody body) =>
      _api.createProduct(body);
}
