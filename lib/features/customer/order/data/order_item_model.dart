import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';

class OrderItemModel {
  const OrderItemModel({
    required this.product,
    required this.quantity,
  });

  final ProductGetAllModel product;
  final int quantity;

  double get unitPrice => product.price ?? 0;
  double get total => unitPrice * quantity;

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      product: ProductGetAllModel.fromJson(
        Map<String, dynamic>.from(map['product'] as Map),
      ),
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'product': {
        'id': product.id,
        'title': product.title,
        'price': product.price,
        'images': product.images,
        'description': product.description,
        'category': {
          'id': product.category?.id,
          'name': product.category?.name,
        },
      },
      'quantity': quantity,
    };
  }
}