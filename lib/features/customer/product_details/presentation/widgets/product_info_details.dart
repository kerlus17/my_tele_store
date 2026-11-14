import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';

class ProductInfoDetails extends StatelessWidget {
  const ProductInfoDetails({
    required this.title,
    required this.categoryName,
    required this.price,
    this.oldPrice,
    this.rating,
    super.key,
  });

  final String title;
  final String categoryName;
  final double price;
  final double? oldPrice;
  final double? rating;

  String _format(double value) {
    return value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextApp(
                text: title,
                maxLines: 2,
                theme: context.textStyle.copyWith(
                  fontSize: 22.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: context.color.textColor,
                ),
              ),
              SizedBox(height: 6.h),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.color.navBarbg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: context.color.switchTrack!,
                        width: 0.5,
                      ),
                    ),
                    child: TextApp(
                      text: categoryName,
                      maxLines: 1,
                      theme: context.textStyle.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeightHelper.regular,
                        color: context.color.inactive,
                      ),
                    ),
                  ),
                  if (rating != null) ...[
                    SizedBox(width: 10.w),
                    Icon(
                      Icons.star_rounded,
                      size: 16.r,
                      color: context.color.navBarSelectedTab,
                    ),
                    SizedBox(width: 3.w),
                    TextApp(
                      text: rating!.toStringAsFixed(1),
                      theme: context.textStyle.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeightHelper.regular,
                        color: context.color.textColor!.withOpacity(0.75),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (oldPrice != null)
              TextApp(
                text: '\$${_format(oldPrice!)}',
                theme: context.textStyle.copyWith(
                  fontSize: 11.sp,
                  fontWeight: FontWeightHelper.regular,
                  color: context.color.inactive,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: context.color.inactive,
                ),
              ),
            TextApp(
              text: '\$${_format(price)}',
              theme: context.textStyle.copyWith(
                fontSize: 24.sp,
                fontWeight: FontWeightHelper.bold,
                color: context.color.navBarSelectedTab,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
