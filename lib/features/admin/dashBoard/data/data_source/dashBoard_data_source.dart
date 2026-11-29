import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/dashBoard/data/models/categories_number_response.dart';
import 'package:tele_store/features/admin/dashBoard/data/models/products_number_response.dart';
import 'package:tele_store/features/admin/dashBoard/data/models/users_number_response.dart';

class DashboardDataSource {
  DashboardDataSource(this._api);

  final ApiService _api;

  Future<CategoriesNumberResponse> numberOfCategories() =>
      _api.numberOfCategories();

  Future<UsersNumberResponse> numberOfUsers() => _api.numberOfUsers();

  Future<ProductsNumberResponse> numberOfProducts() => _api.numberOfProducts();
}
