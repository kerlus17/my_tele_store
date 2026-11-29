import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/colors/colors_dark.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

import 'package:tele_store/features/admin/orders_admin/widgets/order_format.dart';
import 'package:tele_store/features/customer/order/presentation/widgets/order_card.dart';

class OrderStatusCard extends StatelessWidget {
  const OrderStatusCard({
    required this.order,
    this.skew = -0.18,
    super.key,
  });

  final OrderModel order;
  final double skew;

  @override
  Widget build(BuildContext context) {
    final color = context.color;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Stack(
        children: [
          Positioned.fill(
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.skewX(skew),
              child: Container(
                decoration: BoxDecoration(
                  color: color.containerLinear1,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: color.cardBorder!, width: 0.8),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(26.w, 14.h, 26.w, 16.h),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OrderStatusPill(status: order.status),
                    TextApp(
                      text: formatDateTime(order.createdAt),
                      theme: context.textStyle.copyWith(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeightHelper.regular,
                        color: color.onAccentSoft,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                _OrderStepper(status: order.status),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderStepper extends StatelessWidget {
  const _OrderStepper({required this.status});

  final OrderStatus status;

  static const _steps = [
    OrderStatus.pending,
    OrderStatus.onTheWay,
    OrderStatus.delivered,
  ];

  Color _statusColor(BuildContext context, OrderStatus step) {
    switch (step) {
      case OrderStatus.pending:
        return context.color.warning!;
      case OrderStatus.onTheWay:
        return ColorsDark.blueLight;
      case OrderStatus.delivered:
        return context.color.success!;
    }
  }

  IconData _statusIcon(OrderStatus step) {
    switch (step) {
      case OrderStatus.pending:
        return Icons.schedule_rounded;
      case OrderStatus.onTheWay:
        return Icons.local_shipping_outlined;
      case OrderStatus.delivered:
        return Icons.check_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _steps.indexOf(status);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _steps.length; i++) ...[
          _StepItem(
            label: _steps[i].label,
            icon: i < currentIndex
                ? Icons.check_rounded
                : _statusIcon(_steps[i]),
            isDone: i < currentIndex,
            isCurrent: i == currentIndex,
            currentColor: _statusColor(context, _steps[i]),
            currentIconColor: _steps[i] == OrderStatus.delivered
                ? ColorsDark.white
                : ColorsDark.mainColor,
          ),
          if (i < _steps.length - 1)
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Container(
                  height: 2.h,
                  color: i < currentIndex
                      ? context.color.bluePinkLight
                      : context.color.switchTrack,
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _StepItem extends StatelessWidget {
  const _StepItem({
    required this.label,
    required this.icon,
    required this.isDone,
    required this.isCurrent,
    required this.currentColor,
    required this.currentIconColor,
  });

  final String label;
  final IconData icon;
  final bool isDone;
  final bool isCurrent;
  final Color currentColor;
  final Color currentIconColor;

  @override
  Widget build(BuildContext context) {
    final color = context.color;
    final Color background;
    final Color border;

    if (isCurrent) {
      background = currentColor;
      border = currentColor;
    } else if (isDone) {
      background = color.bluePinkLight!;
      border = color.bluePinkLight!;
    } else {
      background = color.navBarbg!;
      border = color.switchTrack!;
    }

    return SizedBox(
      width: 64.w,
      child: Column(
        children: [
          Container(
            height: 22.r,
            width: 22.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: background,
              border: Border.all(color: border, width: 1.5),
            ),
            child: (isCurrent || isDone)
                ? Icon(
                    icon,
                    size: 13.r,
                    color: isCurrent ? currentIconColor : color.onAccent,
                  )
                : null,
          ),
          SizedBox(height: 5.h),
          TextApp(
            text: label,
            maxLines: 1,
            textAlign: TextAlign.center,
            theme: context.textStyle.copyWith(
              fontSize: 10.5.sp,
              fontWeight: isCurrent
                  ? FontWeightHelper.bold
                  : FontWeightHelper.regular,
              color: isCurrent ? color.onAccent : color.onAccentSoft,
            ),
          ),
        ],
      ),
    );
  }
}
