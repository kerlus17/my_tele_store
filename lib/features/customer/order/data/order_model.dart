import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_store/core/enums/payment_enum.dart';
import 'package:tele_store/features/customer/order/data/order_item_model.dart';

enum OrderStatus {
  pending('pending'),
  onTheWay('on_the_way'),
  delivered('delivered');

  const OrderStatus(this.value);

  final String value;

  bool get isPending => this == OrderStatus.pending;
  bool get isOnTheWay => this == OrderStatus.onTheWay;
  bool get isDelivered => this == OrderStatus.delivered;

  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Preparing';
      case OrderStatus.onTheWay:
        return 'On the way';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  static OrderStatus fromValue(String? value) {
    return OrderStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => OrderStatus.pending,
    );
  }
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.discountAmount,
    required this.total,
    required this.paymentMethod,
    this.status = OrderStatus.pending,
    this.discountPercent,
    this.discountCode,
    this.createdAt,
  });

  final int id;
  final List<OrderItemModel> items;
  final double subtotal;
  final double discountAmount;
  final double? discountPercent;
  final String? discountCode;
  final double total;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final DateTime? createdAt;

  bool get hasDiscount => discountAmount > 0;

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  factory OrderModel.create({
    required int id,
    required List<OrderItemModel> items,
    required PaymentMethod paymentMethod,
    double? discountPercent,
    double discountAmount = 0,
    String? discountCode,
  }) {
    final subtotal = _round(items.fold(0.0, (sum, item) => sum + item.total));

    final rawDiscount = discountPercent != null
        ? subtotal * discountPercent / 100
        : discountAmount;
    final discount = _round(rawDiscount.clamp(0, subtotal).toDouble());

    return OrderModel(
      id: id,
      items: items,
      subtotal: subtotal,
      discountAmount: discount,
      discountPercent: discount > 0 ? discountPercent : null,
      discountCode: discount > 0 ? discountCode : null,
      total: _round(subtotal - discount),
      paymentMethod: paymentMethod,
    );
  }

  factory OrderModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final rawItems = data['items'] as List<dynamic>? ?? [];

    return OrderModel(
      id: (data['id'] as num?)?.toInt() ?? int.tryParse(doc.id) ?? 0,
      items: rawItems
          .map(
            (e) => OrderItemModel.fromMap(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
      subtotal: (data['subtotal'] as num?)?.toDouble() ?? 0,
      discountAmount: (data['discountAmount'] as num?)?.toDouble() ?? 0,
      discountPercent: (data['discountPercent'] as num?)?.toDouble(),
      discountCode: data['discountCode'] as String?,
      total: (data['total'] as num?)?.toDouble() ?? 0,
      status: OrderStatus.fromValue(data['status'] as String?),
      paymentMethod: PaymentMethod.values.firstWhere(
        (method) => method.name == data['paymentMethod'],
        orElse: () => PaymentMethod.cash,
      ),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'discountAmount': discountAmount,
      'discountPercent': discountPercent,
      'discountCode': discountCode,
      'total': total,
      'status': status.value,
      'paymentMethod': paymentMethod.name,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  static double _round(double value) => (value * 100).roundToDouble() / 100;
}