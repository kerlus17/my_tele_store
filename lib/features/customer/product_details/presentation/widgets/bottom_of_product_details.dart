import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';
import 'package:tele_store/features/customer/cart/presentaion/controller/cart_controller.dart';

class ProductBottomBar extends StatelessWidget {
  const ProductBottomBar({
    required this.productid,
    required this.onAddToCart,
    required this.onFavouriteTap,
    this.isFavourite = false,
    this.isLoading = false,
    this.skew = -0.18,
    super.key,
  });

  final VoidCallback onAddToCart;
  final VoidCallback onFavouriteTap;
  final bool isFavourite;
  final bool isLoading;
  final double skew;
  final int productid;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onFavouriteTap,
              child: SizedBox(
                height: 52.h,
                width: 52.h,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.skewX(skew),
                        child: Container(
                          decoration: BoxDecoration(
                            color: context.color.navBarbg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: context.color.bluePinkLight!,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      size: 24.r,
                      color: context.color.navBarSelectedTab,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: isLoading ? null : onAddToCart,
                child: SizedBox(
                  height: 52.h,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.skewX(skew),
                          child: Container(
                            decoration: BoxDecoration(
                              color: context.color.bluePinkLight,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      if (isLoading)
                        SizedBox(
                          height: 22.r,
                          width: 22.r,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: context.color.onAccent,
                          ),
                        )
                      else
                        StreamBuilder<List<CartItemModel>>(
                          stream: CartController().getProductsFromCart(),
                          builder: (context, asyncSnapshot) {
                            final items = asyncSnapshot.data!;

                            bool isAdded = items.any(
                              (item) =>
                                  int.parse(item.product.id ?? '0') ==
                                  productid,
                            );
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                isAdded
                                    ? Icon(
                                        Icons.thumb_up_rounded,
                                        size: 22.r,
                                        color: context.color.onAccent,
                                      )
                                    : Icon(
                                        Icons.shopping_cart_outlined,
                                        size: 22.r,
                                        color: context.color.onAccent,
                                      ),
                                SizedBox(width: 10.w),

                                TextApp(
                                  text: isAdded
                                      ? " it is Done "
                                      : "add to cart",
                                  maxLines: 1,
                                  theme: context.textStyle.copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeightHelper.bold,
                                    color: context.color.onAccent,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                    ],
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
