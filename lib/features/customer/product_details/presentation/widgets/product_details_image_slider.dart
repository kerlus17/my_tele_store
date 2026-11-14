import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/extentions/string_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';

class ProductImageCardDetails extends StatelessWidget {
  const ProductImageCardDetails({
    required this.imgUrl,
    this.discountText,
    this.height = 170,
    this.skew = -0.18,
    super.key,
  });

  final String imgUrl;
  final String? discountText;
  final double height;
  final double skew;

  @override
  Widget build(BuildContext context) {
    final cardHeight = height.h;
    final extra = math.tan(skew.abs()) * cardHeight / 2;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: extra),
      child: SizedBox(
        height: cardHeight,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned.fill(
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.skewX(skew),
                child: Container(
                  decoration: BoxDecoration(
                    color: context.color.containerLinear1,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: context.color.cardBorder!,
                      width: 0.8,
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: extra + 16.w,
                  vertical: 16.h,
                ),
                child: CachedNetworkImage(
                  imageUrl: imgUrl.imageProductFormate(),
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const SizedBox.shrink(),
                  errorWidget: (context, url, error) => Icon(
                    Icons.error,
                    color: context.color.error,
                    size: 40,
                  ),
                ),
              ),
            ),
            if (discountText != null)
              Positioned(
                top: 12.h,
                left: extra + 10.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 3.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.color.bluePinkLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextApp(
                    text: discountText!,
                    theme: context.textStyle.copyWith(
                      fontSize: 11.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: context.color.onAccent,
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
