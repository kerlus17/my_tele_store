import 'package:tele_store/core/serves/graphql/api_service.dart';
import 'package:tele_store/features/admin/users/data/models/get_all_users_response.dart';

class UsersDataSource {
  const UsersDataSource(this._api);

  final ApiService _api;

  Future<GetAllUsersResponse> getAllUsers() => _api.getAllUsers();

  Future<void> deleteUser({required String userId}) => _api.deleteUser(userId);
}
