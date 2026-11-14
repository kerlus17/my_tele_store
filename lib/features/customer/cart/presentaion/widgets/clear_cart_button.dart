import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tele_store/core/common/toast/show_toast.dart';
import 'package:tele_store/core/common/widgets/custom_linear_button.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';

class ClearCartButton extends StatelessWidget {
  const ClearCartButton({super.key});

  Future<void> _confirm(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear cart?'),
        content: const Text('All items will be removed from your cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AddProductToCartBloc>().add(
                AddProductToCartEvent.deleteAllCart(),
              );
              Navigator.pop(ctx, true);
            },
            child: Text('Clear', style: TextStyle(color: context.color.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddProductToCartBloc, AddProductToCartState>(
      builder: (context, state) {
        return state.maybeWhen(
          loadingAll: () {
            return Transform(
              transform: Matrix4.skewX(-0.2),
              child: CustomLinearButton(
                onPressed: () => _confirm(context),
                child: CircularProgressIndicator(
                  color: context.color.mainColor,
                ),
              ),
            );
          },
          error: (error) {
            ShowToast.showToastErrorTop(
              context: context,
              seconds: 1,
              message: "we have error,sorry",
            );
            return Transform(
              transform: Matrix4.skewX(0.2),
              child: CustomLinearButton(
                onPressed: () => _confirm(context),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            );
          },
          orElse: () {
            return Transform(
              transform: Matrix4.skewX(0.2),
              child: CustomLinearButton(
                onPressed: () => _confirm(context),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
