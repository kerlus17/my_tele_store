import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_store/core/utils/app_strings.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

typedef UserOrder = ({String userId, OrderModel order});

class OrdersController {
  OrdersController({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  static const String _ordersCollection = 'orders';

  CollectionReference<Map<String, dynamic>> _orders(String userId) => _firestore
      .collection(usersCollection)
      .doc(userId)
      .collection(_ordersCollection);

  Future<void> createOrder({
    required String userId,
    required OrderModel order,
  }) async {
    if (order.items.isEmpty) {
      throw Exception('فشل في إنشاء الأوردر: الأوردر فارغ');
    }

    try {
      final ref = _orders(userId).doc(order.id.toString());
      final snap = await ref.get();
      if (snap.exists) {
        throw Exception('رقم الأوردر موجود بالفعل');
      }
      await ref.set(order.toMap());
    } catch (e) {
      throw Exception('فشل في إنشاء الأوردر: $e');
    }
  }

  Future<void> cancelOrder({
    required String userId,
    required int orderId,
  }) async {
    try {
      await _orders(userId).doc(orderId.toString()).delete();
    } catch (e) {
      throw Exception('فشل في إلغاء الأوردر: $e');
    }
  }

  Future<void> updateOrderStatus({
    required String userId,
    required int orderId,
    required OrderStatus status,
  }) async {
    try {
      await _orders(
        userId,
      ).doc(orderId.toString()).update({'status': status.value});
    } catch (e) {
      throw Exception('فشل في تحديث حالة الأوردر: $e');
    }
  }

  Future<void> markAsPending({
    required String userId,
    required int orderId,
  }) => updateOrderStatus(
    userId: userId,
    orderId: orderId,
    status: OrderStatus.pending,
  );

  Future<void> markAsOnTheWay({
    required String userId,
    required int orderId,
  }) => updateOrderStatus(
    userId: userId,
    orderId: orderId,
    status: OrderStatus.onTheWay,
  );

  Future<void> markAsDelivered({
    required String userId,
    required int orderId,
  }) => updateOrderStatus(
    userId: userId,
    orderId: orderId,
    status: OrderStatus.delivered,
  );

  Stream<OrderModel?> watchOrder({
    required String userId,
    required int orderId,
  }) {
    return _orders(userId).doc(orderId.toString()).snapshots().map(
      (doc) => doc.exists ? OrderModel.fromDoc(doc) : null,
    );
  }

  Stream<List<UserOrder>> getOrders({String? userId}) {
    final Query<Map<String, dynamic>> query = userId == null
        ? _firestore.collectionGroup(_ordersCollection)
        : _orders(userId);

    return query
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => (
                  userId: doc.reference.parent.parent?.id ?? '',
                  order: OrderModel.fromDoc(doc),
                ),
              )
              .toList(),
        );
  }
}