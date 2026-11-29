import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/add_categories/data/models/get_all_categories_response.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/home/data/models/banner_response.dart';

class HomeDataSource {
  const HomeDataSource(this._api);

  final ApiService _api;

  Future<BannersResponse> getBanners() => _api.getBanners();

  Future<CategoriesGetAllResponse> getAllCategories() =>
      _api.getAllCategories();

  Future<GetAllProductResponse> getAllProducts() => _api.getAllProducts();
}
