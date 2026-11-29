import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/routes/app_routes.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/admin/orders_admin/screen/order_detail_screen.dart';
import 'package:tele_store/features/admin/orders_admin/widgets/admin_order_card.dart';
import 'package:tele_store/features/customer/order/controller/orders_controller.dart';

class OrderAdminBody extends StatefulWidget {
  const OrderAdminBody({super.key});

  @override
  State<OrderAdminBody> createState() => _OrderAdminBodyState();
}

class _OrderAdminBodyState extends State<OrderAdminBody> {
  late final Stream<List<UserOrder>> _stream = OrdersController().getOrders();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<UserOrder>>(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint('Orders stream error: ${snapshot.error}');
          return _Message(
            text: 'Could not load orders\n${snapshot.error}',
            color: context.color.error,
          );
        }

        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(
              color: context.color.bluePinkLight,
            ),
          );
        }

        final orders = snapshot.data!;
        if (orders.isEmpty) {
          return _Message(
            text: 'No orders yet',
            color: context.color.inactive,
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final item = orders[index];
            return AdminOrderCard(
              order: item.order,
              userId: item.userId,
              onTap: () {
                context.pushName(
                  AppRoutes.orderDetailsAdmin,
                  arguments: OrderDetailArgs(
                    userId: item.userId,
                    orderId: item.order.id,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, required this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: TextApp(
          text: text,
          textAlign: TextAlign.center,
          theme: context.textStyle.copyWith(
            fontSize: 13.sp,
            fontWeight: FontWeightHelper.regular,
            color: color,
          ),
        ),
      ),
    );
  }
}
