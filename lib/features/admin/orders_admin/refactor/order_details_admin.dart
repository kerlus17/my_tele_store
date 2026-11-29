import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/toast/show_toast.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/admin/orders_admin/widgets/order_action_bar.dart';
import 'package:tele_store/features/admin/orders_admin/widgets/order_admin_box.dart';
import 'package:tele_store/features/admin/orders_admin/widgets/order_status_card.dart';
import 'package:tele_store/features/customer/order/controller/orders_controller.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

class OrderDetailsAdmin extends StatefulWidget {
  const OrderDetailsAdmin({
    required this.userId,
    required this.orderId,
    super.key,
  });

  final String userId;
  final int orderId;

  @override
  State<OrderDetailsAdmin> createState() => _OrderDetailsAdminState();
}

class _OrderDetailsAdminState extends State<OrderDetailsAdmin> {
  final _controller = OrdersController();
  late final Stream<OrderModel?> _stream = _controller.watchOrder(
    userId: widget.userId,
    orderId: widget.orderId,
  );
  bool _loading = false;

  Future<void> _run(Future<void> Function() action, String success) async {
    setState(() => _loading = true);
    try {
      await action();
      if (!mounted) {
        return;
      }
      ShowToast.showToastSuccessTop(context: context, message: success);
    } catch (_) {
      if (!mounted) {
        return;
      }
      ShowToast.showToastErrorTop(
        context: context,
        message: 'Something went wrong, try again',
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _next(OrderModel order) {
    return order.status.isPending
        ? _run(
            () => _controller.markAsOnTheWay(
              userId: widget.userId,
              orderId: order.id,
            ),
            'Order is on the way',
          )
        : _run(
            () => _controller.markAsDelivered(
              userId: widget.userId,
              orderId: order.id,
            ),
            'Order delivered',
          );
  }

  Future<void> _cancel(OrderModel order) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel order?'),
        content: const Text('This order will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              'Cancel order',
              style: TextStyle(color: context.color.error),
            ),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) {
      return;
    }
    await _run(
      () => _controller.cancelOrder(userId: widget.userId, orderId: order.id),
      'Order cancelled',
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<OrderModel?>(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          debugPrint('Order stream error: ${snapshot.error}');
          return _Message(
            text: 'Could not load order',
            color: context.color.error,
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: context.color.bluePinkLight,
            ),
          );
        }
        final order = snapshot.data;
        if (order == null) {
          return _Message(
            text: 'This order no longer exists',
            color: context.color.inactive,
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                children: [
                  OrderStatusCard(order: order),
                  SizedBox(height: 14.h),
                  OrderProductsBox(order: order),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
            OrderActionsBar(
              status: order.status,
              loading: _loading,
              onCancel: () => _cancel(order),
              onNext: () => _next(order),
            ),
          ],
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
      child: TextApp(
        text: text,
        textAlign: TextAlign.center,
        theme: context.textStyle.copyWith(
          fontSize: 13.sp,
          fontWeight: FontWeightHelper.regular,
          color: color,
        ),
      ),
    );
  }
}
