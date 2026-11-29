import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tele_store/core/serves/shared_pref/pref_keys.dart';
import 'package:tele_store/features/customer/order/controller/orders_controller.dart';
import 'package:tele_store/features/customer/order/presentation/widgets/order_card.dart';

class OrdersBody extends StatelessWidget {
  const OrdersBody({super.key});

  Future<String> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    final dynamic idValue = prefs.get(prefKeys.userId);
    return idValue?.toString() ?? '0';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: getUserId(),
      builder: (context, userSnapshot) {
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userSnapshot.hasError) {
          return Center(child: Text('Error: ${userSnapshot.error}'));
        }

        final userId = userSnapshot.data ?? '0';

        return Container(
          child: StreamBuilder<List<UserOrder>>(
            stream: OrdersController().getOrders(userId: userId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No orders found'));
              }

              final orders = snapshot.data!;

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: ListView.builder(
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    return OrderCard(
                      order: orders[index].order,
                      onCancel: () {
                        OrdersController().cancelOrder(
                          userId: userId,
                          orderId: orders[index].order.id,
                        );
                      },
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}