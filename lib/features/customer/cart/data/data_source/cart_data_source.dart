import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_store/core/serves/shared_pref/pref_keys.dart';
import 'package:tele_store/core/serves/shared_pref/shared_pref.dart';
import 'package:tele_store/core/utils/app_strings.dart';
import 'package:tele_store/core/utils/app_values.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';

class CartDataSource {
  const CartDataSource();

  CollectionReference<Map<String, dynamic>> get _cart => FirebaseFirestore
      .instance
      .collection(usersCollection)
      .doc(SharedPref().getInt(prefKeys.userId).toString())
      .collection(cartCollection);

  Future<void> addProductToCart({
    required ProductGetAllModel product,
    int quantity = 1,
  }) async {
    final ref = _cart.doc(product.id ?? AppValues.randomStringId);

    final snap = await ref.get();
    if (snap.exists) {
      await ref.update({'quantity': FieldValue.increment(quantity)});
      return;
    }

    await ref.set({
      'id': product.id,
      'title': product.title,
      'price': product.price,
      'images': product.images,
      'description': product.description,
      'category': {
        'id': product.category?.id,
        'name': product.category?.name,
      },
      'quantity': quantity,
      'created_at': FieldValue.serverTimestamp(),
    });
  }

  Future<void> decrementProduct(String docId) async {
    final ref = _cart.doc(docId);
    await FirebaseFirestore.instance.runTransaction((tx) async {
      final snap = await tx.get(ref);
      if (!snap.exists) return;
      final current = (snap.data()?['quantity'] as num?)?.toInt() ?? 1;
      if (current > 1) {
        tx.update(ref, {'quantity': current - 1});
      } else {
        tx.delete(ref);
      }
    });
  }

  Future<void> removeProduct(String docId) => _cart.doc(docId).delete();

  Future<void> clearCart() async {
    final snap = await _cart.get();
    final batch = FirebaseFirestore.instance.batch();
    for (final doc in snap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
