import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/animation/cart_animation.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';

class AddToCartWidetForMain extends StatelessWidget {
  const AddToCartWidetForMain({
    required this.product,
    required this.quantity,
    this.skew = -0.12,
    super.key,
  });

  final ProductGetAllModel product;
  final int quantity;
  final double skew;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AddProductToCartBloc>(),
      child: Builder(
        builder: (context) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.skewY(skew),
          child: InkWell(
            onTap: () {
              FlyToCart.run(
                context,
                size: 30.r,
                flyer: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(color: Colors.black38, blurRadius: 6),
                    ],
                  ),
                  child: Icon(
                    Icons.add_shopping_cart_rounded,
                    size: 24.r,
                    color: context.color.bluePinkLight,
                  ),
                ),
              );
              context.read<AddProductToCartBloc>().add(
                AddProductToCartEvent.addProduct(
                  product: product,
                  quantity: quantity,
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(5),
              child: Container(
                height: 30.r,
                width: 30.r,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.white,
                ),
                child: Icon(
                  Icons.add_shopping_cart_rounded,
                  size: 30.r,
                  color: context.color.bluePinkLight,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
