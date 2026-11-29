import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/customer/product_details/data/models/product_details_response.dart';

class ProductDetailsDataSource {
  const ProductDetailsDataSource(this._api);

  final ApiService _api;

  Future<ProductDetailsResponse> productDetails({required int id}) =>
      _api.productDetails(id);
}
