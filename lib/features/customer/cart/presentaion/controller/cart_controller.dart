import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_store/core/serves/shared_pref/pref_keys.dart';
import 'package:tele_store/core/serves/shared_pref/shared_pref.dart';
import 'package:tele_store/core/utils/app_strings.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';

class CartController {
  CartController()
      : _cart = FirebaseFirestore.instance
            .collection(usersCollection)
            .doc(SharedPref().getInt(prefKeys.userId).toString())
            .collection(cartCollection);

  final CollectionReference<Map<String, dynamic>> _cart;

  Stream<List<CartItemModel>> getProductsFromCart() {
    return _cart
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(CartItemModel.fromDoc).toList());
  }

  Future<void> updateQuantity(String docId, int quantity) {
    return _cart.doc(docId).update({'quantity': quantity});
  }

  Future<void> removeItem(String docId) => _cart.doc(docId).delete();

  Future<void> clear() async {
    final snap = await _cart.get();
    final batch = FirebaseFirestore.instance.batch();
    for (final doc in snap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
