import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';
import 'package:tele_store/features/customer/cart/presentaion/refactor/cart_body.dart';
import 'package:tele_store/features/customer/cart/presentaion/widgets/cart_summary.dart';

class CartScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AddProductToCartBloc>(),
      
      child: Scaffold(
        body: CartBody(),
        bottomNavigationBar: CartSummary(
          subtotal: 988,
          onCheckout: () {},
        ),
      ),
    );
  }
}
