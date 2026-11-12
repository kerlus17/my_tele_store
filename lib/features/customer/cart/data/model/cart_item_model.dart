import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';

class CartItemModel {
  const CartItemModel({
    required this.docId,
    required this.product,
    required this.quantity,
  });

  final String docId;
  final ProductGetAllModel product;
  final int quantity;

  double get unitPrice => product.price ?? 0;
  double get total => unitPrice * quantity;

  String get imageUrl {
    final images = product.images;
    return (images != null && images.isNotEmpty) ? images.first : '';
  }

  factory CartItemModel.fromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    return CartItemModel(
      docId: doc.id,
      product: ProductGetAllModel.fromJson(data),
      quantity: (data['quantity'] as num?)?.toInt() ?? 1,
    );
  }
}
