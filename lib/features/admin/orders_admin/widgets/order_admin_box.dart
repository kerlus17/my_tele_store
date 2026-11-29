import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/extentions/string_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/order/data/order_item_model.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

import 'package:tele_store/features/admin/orders_admin/widgets/order_format.dart';

class OrderProductsBox extends StatelessWidget {
  const OrderProductsBox({required this.order, super.key});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final color = context.color;

    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 12.h),
      decoration: BoxDecoration(
        color: color.navBarbg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.switchTrack!, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextApp(
                text: 'Products',
                theme: context.textStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: color.textColor,
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: color.containerLinear1,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextApp(
                  text: '${order.items.length}',
                  theme: context.textStyle.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: color.onAccentSoft,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          for (var i = 0; i < order.items.length; i++) ...[
            if (i > 0)
              Divider(
                height: 0.5,
                thickness: 0.5,
                color: color.switchTrack,
              ),
            OrderProductRow(item: order.items[i]),
          ],
          Divider(height: 0.5, thickness: 0.5, color: color.switchTrack),
          SizedBox(height: 8.h),
          OrderSummary(order: order),
        ],
      ),
    );
  }
}

class OrderProductRow extends StatelessWidget {
  const OrderProductRow({required this.item, super.key});

  final OrderItemModel item;

  @override
  Widget build(BuildContext context) {
    final color = context.color;
    final images = item.product.images;
    final image = (images != null && images.isNotEmpty) ? images.first : '';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 9.h),
      child: Row(
        children: [
          Container(
            height: 46.r,
            width: 46.r,
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: color.containerLinear1,
              borderRadius: BorderRadius.circular(12),
            ),
            child: image.isEmpty
                ? Icon(
                    Icons.image_not_supported_outlined,
                    size: 20.r,
                    color: color.onAccentSoft,
                  )
                : CachedNetworkImage(
                    imageUrl: image.imageProductFormate(),
                    fit: BoxFit.contain,
                    errorWidget: (context, url, error) => Icon(
                      Icons.image_not_supported_outlined,
                      size: 20.r,
                      color: color.onAccentSoft,
                    ),
                  ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextApp(
                  text: item.product.title ?? '',
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
                  theme: context.textStyle.copyWith(
                    fontSize: 12.5.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: color.textColor,
                  ),
                ),
                SizedBox(height: 2.h),
                TextApp(
                  text:
                      'ID ${item.product.id ?? '-'} · ${item.product.category?.name ?? ''}',
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
                  theme: context.textStyle.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeightHelper.regular,
                    color: color.onAccentSoft,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: color.bluePinkLight,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: TextApp(
                  text: 'x${item.quantity}',
                  theme: context.textStyle.copyWith(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: color.onAccent,
                  ),
                ),
              ),
              TextApp(
                text: formatMoney(item.total),
                theme: context.textStyle.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: color.ratingStar,
                ),
              ),
              TextApp(
                text: '${formatMoney(item.unitPrice)} each',
                theme: context.textStyle.copyWith(
                  fontSize: 10.sp,
                  fontWeight: FontWeightHelper.regular,
                  color: color.onAccentSoft,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class OrderSummary extends StatelessWidget {
  const OrderSummary({required this.order, super.key});

  final OrderModel order;

  String get _discountLabel {
    final parts = <String>[];
    final code = order.discountCode;
    final percent = order.discountPercent;
    if (code != null && code.isNotEmpty) {
      parts.add(code);
    }
    if (percent != null) {
      parts.add(
        '${percent % 1 == 0 ? percent.toStringAsFixed(0) : percent.toStringAsFixed(1)}%',
      );
    }
    return parts.isEmpty ? 'Discount' : 'Discount (${parts.join(' · ')})';
  }

  @override
  Widget build(BuildContext context) {
    final color = context.color;

    Widget row(String label, String value, {TextStyle? style}) {
      final base = context.textStyle.copyWith(
        fontSize: 12.sp,
        fontWeight: FontWeightHelper.regular,
        color: color.onAccentSoft,
      );
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 3.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextApp(text: label, theme: style ?? base),
            TextApp(text: value, theme: style ?? base),
          ],
        ),
      );
    }

    return Column(
      children: [
        row('Subtotal', formatMoney(order.subtotal)),
        if (order.hasDiscount)
          row(
            _discountLabel,
            '-${formatMoney(order.discountAmount)}',
            style: context.textStyle.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeightHelper.bold,
              color: color.ratingStar,
            ),
          ),
        SizedBox(height: 4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextApp(
              text: 'Total',
              theme: context.textStyle.copyWith(
                fontSize: 15.sp,
                fontWeight: FontWeightHelper.bold,
                color: color.textColor,
              ),
            ),
            TextApp(
              text: formatMoney(order.total),
              theme: context.textStyle.copyWith(
                fontSize: 15.sp,
                fontWeight: FontWeightHelper.bold,
                color: color.ratingStar,
              ),
            ),
          ],
        ),
      ],
    );
  }
}