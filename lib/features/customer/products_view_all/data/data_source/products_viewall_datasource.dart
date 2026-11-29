import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';

class ProductsViewAllDataSource {
  const ProductsViewAllDataSource(this._api);

  final ApiService _api;

  Future<GetAllProductResponse> getProductsViewAll({required int offset}) =>
      _api.getProductsPage(limit: 6, skip: offset);
}
