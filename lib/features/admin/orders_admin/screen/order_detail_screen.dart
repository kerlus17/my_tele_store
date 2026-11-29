import 'package:flutter/material.dart';
import 'package:tele_store/core/common/widgets/admin_app_bar.dart';
import 'package:tele_store/core/style/colors/colors_dark.dart';
import 'package:tele_store/features/admin/orders_admin/refactor/order_details_admin.dart';

class OrderDetailArgs {
  const OrderDetailArgs({required this.userId, required this.orderId});

  final String userId;
  final int orderId;
}

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({required this.args, super.key});

  final OrderDetailArgs args;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsDark.mainColor,
      appBar: AdminAppBar(
        title: 'Order #${args.orderId}',
        isMain: false,
        backgroundColor: ColorsDark.mainColor,
      ),
      body: OrderDetailsAdmin(userId: args.userId, orderId: args.orderId),
    );
  }
}
