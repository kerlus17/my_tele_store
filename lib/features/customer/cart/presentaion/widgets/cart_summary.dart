import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_linear_button.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';

class CartSummary extends StatelessWidget {
  const CartSummary({
    required this.subtotal,
    required this.onCheckout,
    this.shipping = 0,
    super.key,
  });

  final double subtotal;
  final double shipping; 
  final VoidCallback onCheckout;

  String _money(double v) => '\$${v.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final color = context.color;

    return Container(
      padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 12.h),
      decoration: BoxDecoration(
        color: color.navBarbg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
        border: Border(top: BorderSide(color: color.switchTrack!)),
        boxShadow: [
          BoxShadow(
            color: color.bluePinkDark!.withOpacity(0.18),
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _line(context, 'Subtotal', _money(subtotal)),
            SizedBox(height: 6.h),
            _line(
              context,
              'Shipping',
              shipping == 0 ? 'Free' : _money(shipping),
              valueColor: shipping == 0 ? color.success : null,
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Divider(height: 1, color: color.switchTrack),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextApp(
                  text: 'Total',
                  theme: context.textStyle.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: color.textColor,
                  ),
                ),
                TextApp(
                  text: _money(subtotal + shipping),
                  theme: context.textStyle.copyWith(
                    fontSize: 21.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: color.textColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            CustomLinearButton(
              onPressed: onCheckout,
              height: 50.h,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextApp(
                    text: 'Checkout',
                    theme: context.textStyle.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_forward_rounded, size: 18.r, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _line(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
  }) {
    final color = context.color;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextApp(
          text: label,
          theme: context.textStyle.copyWith(
            fontSize: 13.sp,
            color: color.inactive,
          ),
        ),
        TextApp(
          text: value,
          theme: context.textStyle.copyWith(
            fontSize: 13.sp,
            fontWeight: FontWeightHelper.bold,
            color: valueColor ?? color.textColor,
          ),
        ),
      ],
    );
  }
}
