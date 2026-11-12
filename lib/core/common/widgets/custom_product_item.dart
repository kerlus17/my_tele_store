import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_container_linear_admin.dart';
import 'package:tele_store/core/common/widgets/custom_favourite_button.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/extentions/string_extension.dart';
import 'package:tele_store/core/routes/app_routes.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/cart/presentaion/widgets/add_to_cart_widet_for_main.dart';
import 'package:tele_store/features/customer/favourite/presentation/cubit/favourite/favourite_cubit.dart';

class CustomProductItem extends StatelessWidget {
  const CustomProductItem({
    required this.product,
    required this.quantity,

    this.skew = -0.12,
    super.key,
  });

  final double skew;
  final ProductGetAllModel product;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final cardWidth = 165.w;
    final cardHeight = 215.h;

    return GestureDetector(
      onTap: () {
        context.pushName(AppRoutes.Productdetails, arguments: product);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: SizedBox(
          width: cardWidth,
          height: cardHeight,
          child: Stack(
            children: [
              Positioned.fill(
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.skewY(skew),
                  child: const CustomContainerLinearAdmin(
                    height: double.infinity,
                    width: double.infinity,
                    child: SizedBox.shrink(),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(14.r, 44.r, 14.r, 14.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Center(
                        child: CachedNetworkImage(
                          imageUrl: product.images!.first.imageProductFormate(),
                          fit: BoxFit.contain,
                          width: double.infinity,
                          errorWidget: (context, url, error) => Icon(
                            Icons.error,
                            color: context.color.error,
                            size: 50,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    TextApp(
                      text: product.category!.name ?? '',
                      theme: context.textStyle.copyWith(
                        fontSize: 11.sp,
                        color: context.color.onAccentSoft,
                        fontWeight: FontWeightHelper.regular,
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: 2.h),
                    TextApp(
                      text: product.title ?? '',
                      theme: context.textStyle.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeightHelper.bold,
                      ),
                      maxLines: 1,
                    ),
                    SizedBox(height: 2.h),
                    TextApp(
                      text: '\$ ${product.price}',
                      theme: context.textStyle.copyWith(
                        fontSize: 12.sp,
                        color: context.color.onAccentSoft,
                        fontWeight: FontWeightHelper.medium,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 8.r,
                left: 2.r,
                child: BlocBuilder<FavouriteCubit, FavouriteState>(
                  builder: (context, state) {
                    return CustomFavoriteButton(
                      size: 25,
                      isFavorites: context.read<FavouriteCubit>().isFavourite(
                        product.id.toString(),
                      ),
                      onTap: () async {
                        await context.read<FavouriteCubit>().manageFavourite(
                          product: product,
                        );
                      },
                    );
                  },
                ),
              ),

              Positioned(
                top: 0,
                right: 8.r,
                child: AddToCartWidetForMain(
                  product: product,
                  quantity: quantity,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
