import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/add_categories/data/models/create_category_request_body.dart';
import 'package:tele_store/features/admin/add_categories/data/models/create_category_response.dart';
import 'package:tele_store/features/admin/add_categories/data/models/get_all_categories_response.dart';
import 'package:tele_store/features/admin/add_categories/data/models/update_category_request_body.dart';

class CategoriesAdminDataSource {
  const CategoriesAdminDataSource(this._api);

  final ApiService _api;

  Future<CategoriesGetAllResponse> getAllCategoriesAdmin() =>
      _api.getAllCategories();

  // DummyJSON has no category write endpoints: these always fail and the
  // repo turns the error into a failure state.
  Future<CreateCategoryResponse> createCategory(
    CreateCategoryRequestBody body,
  ) async =>
      _api.categoryWritesUnsupported();

  Future<void> deleteCategory({required String categoryId}) async =>
      _api.categoryWritesUnsupported();

  Future<void> updateCategory(UpdateCategoryRequestBody body) async =>
      _api.categoryWritesUnsupported();
}
