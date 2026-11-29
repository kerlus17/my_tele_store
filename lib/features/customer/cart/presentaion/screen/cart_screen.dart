import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';
import 'package:tele_store/features/customer/cart/presentaion/controller/cart_controller.dart';
import 'package:tele_store/features/customer/cart/presentaion/refactor/cart_body.dart';
import 'package:tele_store/features/customer/cart/presentaion/refactor/checkout_payment.dart';
import 'package:tele_store/features/customer/cart/presentaion/widgets/cart_summary.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddProductToCartBloc>(),

      child: Scaffold(
        body: CartBody(),
        bottomNavigationBar: StreamBuilder<List<CartItemModel>>(
          stream: CartController().getProductsFromCart(),
          builder: (context, asyncSnapshot) {
            final items = asyncSnapshot.data!;
            double total = 0.0;
            for (int i = 0; i < items.length; i++) {
              total += (items[i].product.price! * items[i].quantity);
            }

            return CartSummary(
              subtotal: total,
              onCheckout: () {
                showBottomSheet(
                  context: context,
                  builder: (context) {
                    return CheckoutPayment();
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
