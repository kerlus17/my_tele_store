import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_favourite_button.dart';
import 'package:tele_store/core/common/widgets/custom_share_button.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/favourite/presentation/cubit/favourite/favourite_cubit.dart';
import 'package:tele_store/features/customer/product_details/data/models/product_details_response.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/product_details_image_slider.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/product_info_details.dart';

class ProductDatailsBody extends StatelessWidget {
  const ProductDatailsBody({required this.product, required this.productDetailsmodel, super.key});

  final ProductDetailsModel productDetailsmodel;
  final ProductGetAllModel product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, left: 20.w, right: 20.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomShareButton(
                  size: 30,
                  productId: productDetailsmodel.id.toString(),
                  productTitle: productDetailsmodel.title ?? '',
                ),
                BlocBuilder<FavouriteCubit, FavouriteState>(
                  builder: (context, state) {
                    return CustomFavoriteButton(
                      size: 20,
                      isFavorites: context.read<FavouriteCubit>().isFavourite(
                        productDetailsmodel.id.toString(),
                      ),
                      onTap: () async {
                        await context.read<FavouriteCubit>().manageFavourite(
                          product: ProductGetAllModel(
                            productDetailsmodel.id?.toString(),
                            productDetailsmodel.title,
                            productDetailsmodel.price,
                            productDetailsmodel.images,
                            productDetailsmodel.description,
                            productDetailsmodel.category != null
                                ? CategoryProductModel(
                                    productDetailsmodel.category?.id,
                                    productDetailsmodel.category?.name,
                                  )
                                : null,
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            ProductImageCardDetails(
              imgUrl: productDetailsmodel.images.first,
            ),
            SizedBox(height: 30.h),
            ProductInfoDetails(
              categoryName: product.category!.name??'',
              price: product.price??0,
              title: product.title??'',
              rating: 3.4,

            ),
            SizedBox(height: 15.h),
            TextApp(
              text: productDetailsmodel.description ?? '',
              theme: context.textStyle.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeightHelper.regular,
                color: context.color.textColor,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
