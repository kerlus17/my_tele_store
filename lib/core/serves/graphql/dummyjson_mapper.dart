class CategoryInfo {
  const CategoryInfo({
    required this.id,
    required this.slug,
    required this.name,
    required this.image,
  });

  final int id;
  final String slug;
  final String name;
  final String image;
}

class CategoryRegistry {
  CategoryRegistry(this.all)
    : _bySlug = {for (final c in all) c.slug: c},
      _byId = {for (final c in all) c.id: c};

  final List<CategoryInfo> all;
  final Map<String, CategoryInfo> _bySlug;
  final Map<int, CategoryInfo> _byId;

  String? slugForId(int id) => _byId[id]?.slug;
  CategoryInfo? bySlug(String slug) => _bySlug[slug];

  factory CategoryRegistry.fromResponses({
    required dynamic categories,
    required dynamic thumbnails,
  }) {
    final firstThumb = <String, String>{};
    for (final p in (thumbnails as List? ?? const [])) {
      final m = p as Map<String, dynamic>;
      final slug = m['category'] as String?;
      final thumb = m['thumbnail'] as String?;
      if (slug != null && thumb != null)
        firstThumb.putIfAbsent(slug, () => thumb);
    }

    final list = <CategoryInfo>[];
    var i = 1;
    for (final c in (categories as List)) {
      // Newer API: {slug, name, url}. Older API: plain strings.
      final slug = c is Map ? c['slug'] as String : c as String;
      final name = c is Map ? c['name'] as String : _pretty(slug);
      list.add(
        CategoryInfo(
          id: i++,
          slug: slug,
          name: name,
          image: firstThumb[slug] ?? '',
        ),
      );
    }
    return CategoryRegistry(list);
  }

  static String _pretty(String slug) => slug
      .split('-')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');
}

class DummyJsonMapper {
  DummyJsonMapper._();

  static Map<String, dynamic> _category(String? slug, CategoryRegistry r) {
    final info = slug == null ? null : r.bySlug(slug);
    return {
      'id': (info?.id ?? 0).toString(),
      'name': info?.name ?? slug ?? '',
    };
  }

  static List<String> _images(Map<String, dynamic> p) {
    final imgs =
        (p['images'] as List?)?.map((e) => e.toString()).toList() ?? [];
    if (imgs.isNotEmpty) return imgs;
    final t = p['thumbnail'] as String?;
    return t == null ? <String>[] : [t];
  }

  static Map<String, dynamic> _product(
    Map<String, dynamic> p,
    CategoryRegistry r,
  ) => {
    'id': p['id'].toString(),
    'title': p['title'],
    'price': (p['price'] as num?)?.toDouble(),
    'images': _images(p),
    'description': p['description'],
    'category': _category(p['category'] as String?, r),
  };

  static Map<String, dynamic> productsToLegacy(
    Map<String, dynamic> json,
    CategoryRegistry r,
  ) => {
    'data': {
      'products': (json['products'] as List)
          .map((p) => _product(p as Map<String, dynamic>, r))
          .toList(),
    },
  };

  static Map<String, dynamic> productToDetailsLegacy(
    Map<String, dynamic> p,
    CategoryRegistry r,
  ) => {
    'data': {'product': _product(p, r)},
  };

  static Map<String, dynamic> bannersToLegacy(Map<String, dynamic> json) => {
    'data': {
      'products': (json['products'] as List).map((p) {
        final m = p as Map<String, dynamic>;
        return {
          'title': m['title'],
          'images': [(m['images'] as List).first.toString()],
        };
      }).toList(),
    },
  };

  static Map<String, dynamic> categoriesToLegacy(CategoryRegistry r) => {
    'data': {
      'categories': r.all
          .map(
            (c) => {
              'id': c.id.toString(),
              'name': c.name,
              'image': c.image,
            },
          )
          .toList(),
    },
  };

  static Map<String, dynamic> usersToLegacy(Map<String, dynamic> json) => {
    'data': {
      'users': (json['users'] as List).map((u) {
        final m = u as Map<String, dynamic>;
        return {
          'id': m['id'].toString(),
          'name': '${m['firstName'] ?? ''} ${m['lastName'] ?? ''}'.trim(),
          'email': m['email'],
        };
      }).toList(),
    },
  };

  static Map<String, dynamic> loginToLegacy(Map<String, dynamic> json) => {
    'data': {
      'login': {
        'access_token': json['accessToken'],
        'refresh_token': json['refreshToken'],
      },
    },
  };

  static Map<String, dynamic> userToRole(Map<String, dynamic> u) => {
    'id': u['id'],
    'role': u['role'] == 'admin' ? 'admin' : 'customer',
    'name': '${u['firstName'] ?? ''} ${u['lastName'] ?? ''}'.trim(),
    'email': u['email'],
    'avatar': u['image'],
  };

  static Map<String, dynamic> signUpToLegacy(Map<String, dynamic> u) => {
    'data': {
      'addUser': {'id': u['id']?.toString(), 'email': u['email']},
    },
  };
}
