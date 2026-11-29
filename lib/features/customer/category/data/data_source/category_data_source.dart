import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';

class CatgeoryDataSource {
  const CatgeoryDataSource(this._api);

  final ApiService _api;

  Future<GetAllProductResponse> getCategory({required int categoryId}) =>
      _api.getProductsByCategoryId(categoryId);
}
