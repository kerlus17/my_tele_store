import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/search/data/models/search_request_body.dart';

class SearchDataSource {
  const SearchDataSource(this._api);

  final ApiService _api;

  Future<GetAllProductResponse> searchProduct({
    required SearchRequestBody body,
  }) =>
      _api.searchProducts(
        query: body.searchName,
        priceMin: body.priceMin,
        priceMax: body.priceMax,
      );
}
