import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tele_store/core/app/upload_image/model/upload_image_response.dart';
import 'package:tele_store/core/serves/graphql/dummyjson_mapper.dart';
import 'package:tele_store/features/admin/add_categories/data/models/get_all_categories_response.dart';
import 'package:tele_store/features/admin/add_product/data/models/create_product_request_body.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/admin/add_product/data/models/update_product_request_body.dart';
import 'package:tele_store/features/admin/dashBoard/data/models/categories_number_response.dart';
import 'package:tele_store/features/admin/dashBoard/data/models/products_number_response.dart';
import 'package:tele_store/features/admin/dashBoard/data/models/users_number_response.dart';
import 'package:tele_store/features/admin/users/data/models/get_all_users_response.dart';
import 'package:tele_store/features/auth/data/models/auth_login_response.dart';
import 'package:tele_store/features/auth/data/models/sign_up_request.dart';
import 'package:tele_store/features/auth/data/models/sign_up_response.dart';
import 'package:tele_store/features/auth/data/models/user_role_response.dart';
import 'package:tele_store/features/customer/home/data/models/banner_response.dart';
import 'package:tele_store/features/customer/product_details/data/models/product_details_response.dart';

const String baseUrl = 'https://dummyjson.com';

const String _productFields =
    'title,price,images,thumbnail,description,category';

class ApiService {
  ApiService(this._dio);

  final Dio _dio;

  Future<CategoryRegistry>? _registryFuture;

  Future<CategoryRegistry> _registry() {
    return _registryFuture ??= _loadRegistry().catchError((Object e) {
      _registryFuture = null;
      throw e;
    });
  }

  Future<CategoryRegistry> _loadRegistry() async {
    final results = await Future.wait([
      _dio.get<dynamic>('$baseUrl/products/categories'),
      _dio.get<dynamic>(
        '$baseUrl/products',
        queryParameters: {'limit': 0, 'select': 'category,thumbnail'},
      ),
    ]);
    return CategoryRegistry.fromResponses(
      categories: results[0].data,
      thumbnails: (results[1].data as Map<String, dynamic>)['products'],
    );
  }

  Future<LoginResponse> login(String identifier, String password) async {
    var username = identifier.trim();
    if (username.contains('@')) {
      final res = await _dio.get<dynamic>(
        '$baseUrl/users/filter',
        queryParameters: {
          'key': 'email',
          'value': username,
          'select': 'username',
        },
      );
      final users = (res.data as Map<String, dynamic>)['users'] as List;
      if (users.isEmpty) {
        throw DioException(
          requestOptions: res.requestOptions,
          message: 'No user with this email',
        );
      }
      username = (users.first as Map<String, dynamic>)['username'] as String;
    }

    final res = await _dio.post<dynamic>(
      '$baseUrl/auth/login',
      data: {'username': username, 'password': password},
    );
    return LoginResponse.fromJson(
      DummyJsonMapper.loginToLegacy(res.data as Map<String, dynamic>),
    );
  }

  Future<UserRoleResponse> userRole() async {
    final res = await _dio.get<dynamic>('$baseUrl/auth/me');
    return UserRoleResponse.fromJson(
      DummyJsonMapper.userToRole(res.data as Map<String, dynamic>),
    );
  }

  Future<SignUpResponse> signUp(SignUpRequestBody body) async {
    final parts = body.name.trim().split(RegExp(r'\s+'));
    final res = await _dio.post<dynamic>(
      '$baseUrl/users/add',
      data: {
        'firstName': parts.first,
        'lastName': parts.length > 1 ? parts.sublist(1).join(' ') : '',
        'email': body.email,
        'password': body.password,
        'image': body.avatar,
      },
    );
    return SignUpResponse.fromJson(
      DummyJsonMapper.signUpToLegacy(res.data as Map<String, dynamic>),
    );
  }

  Future<UploadImageResponse> uploadImage(XFile file) async {
    final name = file.name.isEmpty ? 'image' : file.name.split('.').first;
    return UploadImageResponse(
      location:
          '$baseUrl/image/600x600/0a7ea4/ffffff?text=${Uri.encodeComponent(name)}',
    );
  }

  Future<GetAllProductResponse> getAllProducts() async {
    final registry = await _registry();
    final res = await _dio.get<dynamic>(
      '$baseUrl/products',
      queryParameters: {'limit': 0, 'select': _productFields},
    );
    return GetAllProductResponse.fromJson(
      DummyJsonMapper.productsToLegacy(
        res.data as Map<String, dynamic>,
        registry,
      ),
    );
  }

  Future<GetAllProductResponse> getProductsPage({
    required int limit,
    required int skip,
  }) async {
    final registry = await _registry();
    final res = await _dio.get<dynamic>(
      '$baseUrl/products',
      queryParameters: {'limit': limit, 'skip': skip, 'select': _productFields},
    );
    return GetAllProductResponse.fromJson(
      DummyJsonMapper.productsToLegacy(
        res.data as Map<String, dynamic>,
        registry,
      ),
    );
  }

  Future<GetAllProductResponse> getProductsByCategoryId(int categoryId) async {
    final registry = await _registry();
    final slug = registry.slugForId(categoryId);
    if (slug == null) {
      return GetAllProductResponse.fromJson({
        'data': {'products': <dynamic>[]},
      });
    }
    final res = await _dio.get<dynamic>(
      '$baseUrl/products/category/$slug',
      queryParameters: {'limit': 0, 'select': _productFields},
    );
    return GetAllProductResponse.fromJson(
      DummyJsonMapper.productsToLegacy(
        res.data as Map<String, dynamic>,
        registry,
      ),
    );
  }

  Future<GetAllProductResponse> searchProducts({
    String? query,
    int? priceMin,
    int? priceMax,
  }) async {
    final registry = await _registry();
    final q = query?.trim() ?? '';
    final res = await _dio.get<dynamic>(
      q.isNotEmpty ? '$baseUrl/products/search' : '$baseUrl/products',
      queryParameters: {
        if (q.isNotEmpty) 'q': q,
        'limit': 0,
        'select': _productFields,
      },
    );
    final json = DummyJsonMapper.productsToLegacy(
      res.data as Map<String, dynamic>,
      registry,
    );
    final products = (json['data'] as Map<String, dynamic>)['products'] as List;
    final filtered = products.where((p) {
      final price = ((p as Map<String, dynamic>)['price'] as num?) ?? 0;
      if (priceMin != null && priceMin > 0 && price < priceMin) return false;
      if (priceMax != null && priceMax > 0 && price > priceMax) return false;
      return true;
    }).toList();
    return GetAllProductResponse.fromJson({
      'data': {'products': filtered},
    });
  }

  Future<ProductDetailsResponse> productDetails(int id) async {
    final registry = await _registry();
    final res = await _dio.get<dynamic>('$baseUrl/products/$id');
    return ProductDetailsResponse.fromJson(
      DummyJsonMapper.productToDetailsLegacy(
        res.data as Map<String, dynamic>,
        registry,
      ),
    );
  }

  Future<BannersResponse> getBanners() async {
    final res = await _dio.get<dynamic>(
      '$baseUrl/products',
      queryParameters: {
        'limit': 6,
        'sortBy': 'rating',
        'order': 'desc',
        'select': 'title,images',
      },
    );
    return BannersResponse.fromJson(
      DummyJsonMapper.bannersToLegacy(res.data as Map<String, dynamic>),
    );
  }

  Future<void> createProduct(CreateProductRequestBody body) async {
    final registry = await _registry();
    await _dio.post<dynamic>(
      '$baseUrl/products/add',
      data: {
        'title': body.title,
        'description': body.description,
        'price': body.price,
        'images': body.images,
        if (body.images.isNotEmpty) 'thumbnail': body.images.first,
        'category': registry.slugForId(body.categoryId.toInt()),
      },
    );
  }

  Future<void> updateProduct(UpdateProductRequestBody body) async {
    final registry = await _registry();
    await _dio.put<dynamic>(
      '$baseUrl/products/${body.productId}',
      data: {
        'title': body.title,
        'description': body.description,
        'price': body.price,
        'images': body.imageList,
        'category': registry.slugForId(body.categoryId.toInt()),
      },
    );
  }

  Future<void> deleteProduct(String id) async {
    await _dio.delete<dynamic>('$baseUrl/products/$id');
  }

  Future<CategoriesGetAllResponse> getAllCategories() async {
    final registry = await _registry();
    return CategoriesGetAllResponse.fromJson(
      DummyJsonMapper.categoriesToLegacy(registry),
    );
  }

  Never categoryWritesUnsupported() => throw UnsupportedError(
    'DummyJSON does not support creating, updating or deleting categories.',
  );

  Future<GetAllUsersResponse> getAllUsers() async {
    final res = await _dio.get<dynamic>(
      '$baseUrl/users',
      queryParameters: {'limit': 0, 'select': 'firstName,lastName,email'},
    );
    return GetAllUsersResponse.fromJson(
      DummyJsonMapper.usersToLegacy(res.data as Map<String, dynamic>),
    );
  }

  Future<void> deleteUser(String userId) async {
    await _dio.delete<dynamic>('$baseUrl/users/$userId');
  }

  Future<ProductsNumberResponse> numberOfProducts() async {
    final res = await _dio.get<dynamic>(
      '$baseUrl/products',
      queryParameters: {'limit': 0, 'select': 'title'},
    );
    return ProductsNumberResponse.fromJson({'data': res.data});
  }

  Future<UsersNumberResponse> numberOfUsers() async {
    final res = await _dio.get<dynamic>(
      '$baseUrl/users',
      queryParameters: {'limit': 0, 'select': 'firstName'},
    );
    final users = (res.data as Map<String, dynamic>)['users'] as List;
    return UsersNumberResponse.fromJson({
      'data': {
        'users': users
            .map((u) => {'name': (u as Map<String, dynamic>)['firstName']})
            .toList(),
      },
    });
  }

  Future<CategoriesNumberResponse> numberOfCategories() async {
    final registry = await _registry();
    return CategoriesNumberResponse.fromJson({
      'data': {
        'categories': registry.all.map((c) => {'name': c.name}).toList(),
      },
    });
  }
}
