import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/enums/payment_enum.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/extentions/string_extension.dart';
import 'package:tele_store/core/style/colors/colors_dark.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    required this.order,
    this.onCancel,
    this.skew = -0.18,
    super.key,
  });

  final OrderModel order;
  final VoidCallback? onCancel;
  final double skew;

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  String get _shortId {
    final id = order.id.toString();
    return id.length > 6 ? id.substring(id.length - 6) : id;
  }

  String get _date {
    final date = order.createdAt;
    if (date == null) {
      return '';
    }
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  String _money(double value) {
    return '\$${value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2)}';
  }

  String get _discountTag {
    final percent = order.discountPercent;
    if (percent != null) {
      return '-${percent % 1 == 0 ? percent.toStringAsFixed(0) : percent.toStringAsFixed(1)}%';
    }
    return '-${_money(order.discountAmount)}';
  }

  @override
  Widget build(BuildContext context) {
    final color = context.color;
    final itemsText =
        '${order.itemsCount} item${order.itemsCount == 1 ? '' : 's'}';
    final date = _date;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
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
            padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 14.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextApp(
                        text: 'Order #$_shortId',
                        maxLines: 1,
                        textOverflow: TextOverflow.ellipsis,
                        theme: context.textStyle.copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: color.onAccent,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    OrderStatusPill(status: order.status),
                  ],
                ),
                SizedBox(height: 3.h),
                TextApp(
                  text: date.isEmpty ? itemsText : '$date · $itemsText',
                  maxLines: 1,
                  theme: context.textStyle.copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeightHelper.regular,
                    color: color.onAccentSoft,
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: OrderThumbnails(order: order)),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (order.hasDiscount)
                          TextApp(
                            text: _money(order.subtotal),
                            theme: context.textStyle.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeightHelper.regular,
                              color: color.onAccentSoft,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: color.onAccentSoft,
                            ),
                          ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (order.hasDiscount) ...[
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6.w,
                                  vertical: 1.h,
                                ),
                                decoration: BoxDecoration(
                                  color: color.bluePinkLight,
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: TextApp(
                                  text: _discountTag,
                                  theme: context.textStyle.copyWith(
                                    fontSize: 10.5.sp,
                                    fontWeight: FontWeightHelper.bold,
                                    color: color.onAccent,
                                  ),
                                ),
                              ),
                              SizedBox(width: 6.w),
                            ],
                            TextApp(
                              text: _money(order.total),
                              theme: context.textStyle.copyWith(
                                fontSize: 20.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: color.ratingStar,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          order.paymentMethod == PaymentMethod.cash
                              ? Icons.payments_outlined
                              : Icons.smartphone_rounded,
                          size: 16.r,
                          color: color.onAccentSoft,
                        ),
                        SizedBox(width: 6.w),
                        TextApp(
                          text: order.paymentMethod == PaymentMethod.cash
                              ? 'Cash'
                              : 'InstaPay',
                          theme: context.textStyle.copyWith(
                            fontSize: 12.sp,
                            fontWeight: FontWeightHelper.regular,
                            color: color.onAccentSoft,
                          ),
                        ),
                      ],
                    ),
                    if (order.status.isPending && onCancel != null)
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: onCancel,
                        child: SizedBox(
                          height: 30.h,
                          width: 108.w,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned.fill(
                                child: Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.skewX(skew),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      border: Border.all(
                                        color: color.onAccent!,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              TextApp(
                                text: 'Cancel order',
                                maxLines: 1,
                                theme: context.textStyle.copyWith(
                                  fontSize: 11.5.sp,
                                  fontWeight: FontWeightHelper.bold,
                                  color: color.onAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrderThumbnails extends StatelessWidget {
  const OrderThumbnails({required this.order, super.key});

  final OrderModel order;

  static const _maxVisible = 3;

  @override
  Widget build(BuildContext context) {
    final items = order.items;
    final visible = items.take(_maxVisible).toList();
    final extra = items.length - visible.length;

    return Row(
      children: [
        ...visible.map((item) {
          final images = item.product.images;
          final image = (images != null && images.isNotEmpty)
              ? images.first
              : '';

          return Padding(
            padding: EdgeInsets.only(right: 6.w),
            child: Container(
              height: 36.r,
              width: 36.r,
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                color: context.color.containerLinear2,
                borderRadius: BorderRadius.circular(10),
              ),
              child: image.isEmpty
                  ? Icon(
                      Icons.image_not_supported_outlined,
                      size: 16.r,
                      color: context.color.onAccentSoft,
                    )
                  : CachedNetworkImage(
                      imageUrl: image.imageProductFormate(),
                      fit: BoxFit.contain,
                      errorWidget: (context, url, error) => Icon(
                        Icons.image_not_supported_outlined,
                        size: 16.r,
                        color: context.color.onAccentSoft,
                      ),
                    ),
            ),
          );
        }),
        if (extra > 0)
          Container(
            height: 36.r,
            width: 36.r,
            decoration: BoxDecoration(
              color: context.color.containerLinear2,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: TextApp(
                text: '+$extra',
                theme: context.textStyle.copyWith(
                  fontSize: 11.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: context.color.onAccent,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class OrderStatusPill extends StatelessWidget {
  const OrderStatusPill({required this.status, super.key});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color foreground;
    final IconData icon;

    switch (status) {
      case OrderStatus.pending:
        background = context.color.warning!;
        foreground = ColorsDark.mainColor;
        icon = Icons.schedule_rounded;
      case OrderStatus.onTheWay:
        background = ColorsDark.blueLight;
        foreground = ColorsDark.mainColor;
        icon = Icons.local_shipping_outlined;
      case OrderStatus.delivered:
        background = context.color.success!;
        foreground = ColorsDark.white;
        icon = Icons.check_rounded;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.r, color: foreground),
          SizedBox(width: 4.w),
          TextApp(
            text: status.label,
            maxLines: 1,
            theme: context.textStyle.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeightHelper.bold,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}