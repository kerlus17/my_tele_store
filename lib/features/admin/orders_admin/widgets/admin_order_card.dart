import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';
import 'package:tele_store/features/customer/order/presentation/widgets/order_card.dart';


class AdminOrderCard extends StatelessWidget {
  const AdminOrderCard({
    required this.order,
    required this.userId,
    required this.onTap,
    this.skew = -0.18,
    super.key,
  });

  final OrderModel order;
  final String userId;
  final VoidCallback onTap;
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

  String _number(double value) {
    return value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
  }

  String _money(double value) => '\$${_number(value)}';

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

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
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
                  SizedBox(height: 10.h),
                  Divider(
                    height: 0.5,
                    thickness: 0.5,
                    color: color.switchTrack,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 22.r,
                            width: 22.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: color.bluePinkLight,
                            ),
                            child: Center(
                              child: TextApp(
                                text: 'U',
                                theme: context.textStyle.copyWith(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeightHelper.bold,
                                  color: color.onAccent,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 7.w),
                          TextApp(
                            text: 'User #$userId',
                            maxLines: 1,
                            theme: context.textStyle.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeightHelper.regular,
                              color: color.onAccentSoft,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          TextApp(
                            text: 'Details',
                            theme: context.textStyle.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeightHelper.bold,
                              color: color.onAccentSoft,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 18.r,
                            color: color.onAccentSoft,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}