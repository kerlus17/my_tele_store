import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';
import 'package:tele_store/features/customer/cart/presentaion/controller/cart_controller.dart';
import 'package:tele_store/features/customer/cart/presentaion/widgets/cart_item_card.dart';

class CartBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<CartItemModel>>(
      stream: CartController().getProductsFromCart(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (!asyncSnapshot.hasData || asyncSnapshot.data!.isEmpty) {
          return const Center(
            child: Text('لا توجد منتجات'),
          );
        }

        final items = asyncSnapshot.data!;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: ListView.separated(
            itemCount: items.length,
            itemBuilder: (context, index) {
              return CartItemCard(
                item: items[index],
                onDelete: () {
                  context.read<AddProductToCartBloc>().add(
                    AddProductToCartEvent.delete(
                      product: items[index],
                    ),
                  );
                },
                onDecrement: () {
                  context.read<AddProductToCartBloc>().add(
                    AddProductToCartEvent.handled(
                      isIncrement: false,
                      product: items[index].product,
                    ),
                  );
                },
                onIncrement: () {
                  context.read<AddProductToCartBloc>().add(
                    AddProductToCartEvent.handled(
                      isIncrement: true,
                      product: items[index].product,
                    ),
                  );
                },
              );
            },
            separatorBuilder: (context, index) => SizedBox(
              height: 10.h,
            ),
          ),
        );
      },
    );
  }
}
