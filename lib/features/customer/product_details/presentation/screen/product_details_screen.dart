import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/common/widgets/custome_app_bar.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/extentions/string_extension.dart';
import 'package:tele_store/core/routes/base_route.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';
import 'package:tele_store/features/customer/favourite/presentation/cubit/favourite/favourite_cubit.dart';
import 'package:tele_store/features/customer/product_details/presentation/refactor/product_custom_painter.dart';
import 'package:tele_store/features/customer/product_details/presentation/refactor/product_datails_body.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/bottom_of_product_details.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/review_section.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({required this.product, super.key});

  final ProductGetAllModel product;

  static void open(
    BuildContext context, {
    required ProductGetAllModel product,
    String title = 'Reviews',
  }) {
    Navigator.of(context).push(
      BaseRoute(
        page: ProductDetailsScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomeAppBar(
        title: product.title!.convertLongString(),
      ),
      body: Stack(
        children: [
          //  الخلفية (CustomPaint)
          CustomPaint(
            size: Size(
              MediaQuery.of(context).size.width,
              MediaQuery.of(context).size.height,
            ),
            painter: DetailsCustomPainter(
              gradient: LinearGradient(
                colors: [
                  context.color.bluePinkLight!,
                  context.color.bluePinkDark!,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: 100.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              
                  ProductDatailsBody(
                    product: product,
                  ),

                  SizedBox(height: 16.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: ReviewsSection(
                      product: product,
                      productTitle: product.title ?? '',
                      categoryName: product.category?.name ?? '',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: BottomAppBar(
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => sl<AddProductToCartBloc>(),
            ),
            BlocProvider(
              create: (context) => sl<FavouriteCubit>(),
            ),
          ],
          child: BlocBuilder<FavouriteCubit, FavouriteState>(
            builder: (context, state) {
              return ProductBottomBar(
                productid: int.parse(product.id ?? '0'),
                onFavouriteTap: () {
                  context.read<FavouriteCubit>().manageFavourite(
                    product: product,
                  );
                },
                isFavourite: context.read<FavouriteCubit>().isFavourite(
                  product.id ?? '0',
                ),
                onAddToCart: () {
                  context.read<AddProductToCartBloc>().add(
                    AddProductToCartEvent.addProduct(
                      product: product,
                      quantity: 1,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}