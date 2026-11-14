import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/extentions/string_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
    super.key,
  });

  final CartItemModel item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final color = context.color;

    return Transform(
      transform: Matrix4.skewX(-0.1),
      child: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: color.navBarbg,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: color.switchTrack!),
          boxShadow: [
            BoxShadow(
              color: color.bluePinkDark!.withOpacity(0.10),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            Row(
              children: [
                Container(
                  height: 96.h,
                  width: 88.w,
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14.r),
                    gradient: LinearGradient(
                      colors: [color.bluePinkLight!, color.bluePinkDark!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: item.imageUrl.imageProductFormate(),
                    fit: BoxFit.contain,
                    errorWidget: (context, url, error) =>
                        Icon(Icons.error, color: color.onAccent),
                  ),
                ),
                SizedBox(width: 12.w),
                // البيانات
                Expanded(
                  child: SizedBox(
                    height: 96.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 9.w,
                                vertical: 3.h,
                              ),
                              decoration: BoxDecoration(
                                color: color.bluePinkLight!.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: TextApp(
                                text: item.product.category?.name ?? '',
                                maxLines: 1,
                                theme: context.textStyle.copyWith(
                                  fontSize: 10.sp,
                                  color: color.bluePinkLight,
                                  fontWeight: FontWeightHelper.medium,
                                ),
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Padding(
                              padding: EdgeInsetsDirectional.only(end: 26.w),
                              child: TextApp(
                                text: item.product.title ?? '',
                                maxLines: 1,
                                textOverflow: TextOverflow.ellipsis,
                                theme: context.textStyle.copyWith(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeightHelper.bold,
                                  color: color.textColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextApp(
                              text: '\$${item.total.toStringAsFixed(2)}',
                              theme: context.textStyle.copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: color.bluePinkLight,
                              ),
                            ),
                            _QuantityStepper(
                              quantity: item.quantity,
                              onIncrement: onIncrement,
                              onDecrement: onDecrement,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // زرار الحذف
            PositionedDirectional(
              top: 0,
              end: 0,
              child: InkWell(
                onTap: onDelete,
                customBorder: const CircleBorder(),
                child: Container(
                  height: 26.r,
                  width: 26.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.error!.withOpacity(0.14),
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 15.r,
                    color: color.error,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final color = context.color;

    return Container(
      padding: EdgeInsets.all(3.r),
      decoration: BoxDecoration(
        color: color.mainColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.switchTrack!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _RoundButton(
            icon: Icons.remove,
            onTap: quantity > 1 ? onDecrement : null,
            background: color.switchTrack,
            iconColor: color.textColor,
          ),
          SizedBox(
            width: 28.w,
            child: Center(
              child: TextApp(
                text: '$quantity',
                theme: context.textStyle.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: color.textColor,
                ),
              ),
            ),
          ),
          _RoundButton(
            icon: Icons.add,
            onTap: onIncrement,
            gradient: LinearGradient(
              colors: [color.bluePinkLight!, color.bluePinkDark!],
            ),
            iconColor: Colors.white,
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.onTap,
    required this.iconColor,
    this.background,
    this.gradient,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? background;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          height: 26.r,
          width: 26.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: background,
            gradient: gradient,
          ),
          child: Icon(icon, size: 15.r, color: iconColor),
        ),
      ),
    );
  }
}
