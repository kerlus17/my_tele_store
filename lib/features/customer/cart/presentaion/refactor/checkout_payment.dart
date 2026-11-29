import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/toast/show_toast.dart';
import 'package:tele_store/core/common/widgets/custom_button.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/core/enums/payment_enum.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/serves/shared_pref/pref_keys.dart';
import 'package:tele_store/core/serves/shared_pref/shared_pref.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/payment_options/payment_options_cubit.dart';
import 'package:tele_store/features/customer/cart/presentaion/controller/cart_controller.dart';
import 'package:tele_store/features/customer/cart/presentaion/widgets/poayment_option.dart';
import 'package:tele_store/features/customer/order/controller/orders_controller.dart';
import 'package:tele_store/features/customer/order/data/order_item_model.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

class CheckoutPayment extends StatelessWidget {
  const CheckoutPayment({super.key});

  Future<void> _confirmOrder(
    BuildContext context,
    PaymentMethod paymentMethod,
  ) async {
    final cartController = CartController();
    final cartItems = await cartController.getProductsFromCart().first;

    if (!context.mounted) {
      return;
    }
    if (cartItems.isEmpty) {
      ShowToast.showToastErrorTop(
        context: context,
        message: 'Your cart is empty',
      );
      return;
    }

    final userId = SharedPref().getInt(prefKeys.userId).toString();
    final order = OrderModel.create(
      id: DateTime.now().millisecondsSinceEpoch,
      paymentMethod: paymentMethod,
      items: cartItems
          .map(
            (item) => OrderItemModel(
              product: item.product,
              quantity: item.quantity,
            ),
          )
          .toList(),
    );

    try {
      await OrdersController().createOrder(userId: userId, order: order);
      await cartController.clear();

      if (!context.mounted) {
        return;
      }
      Navigator.of(context).pop();
      ShowToast.showToastSuccessTop(
        context: context,
        message: 'Order placed successfully',
      );
    } catch (e) {
      if (!context.mounted) {
        return;
      }
      ShowToast.showToastErrorTop(
        context: context,
        message: 'Could not place your order',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<PaymentOptionsCubit>(),
      child: BlocBuilder<PaymentOptionsCubit, PaymentOptionsState>(
        builder: (context, state) {
          final cubit = context.read<PaymentOptionsCubit>();

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 4.h,
                  width: 44.w,
                  decoration: BoxDecoration(
                    color: context.color.switchTrack,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              TextApp(
                text: 'Payment method',
                theme: context.textStyle.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: context.color.textColor,
                ),
              ),
              SizedBox(height: 18.h),
              PoaymentOption(
                title: 'Cash',
                icon: Icons.payments_outlined,
                selected: cubit.payment == PaymentMethod.cash,
                onTap: () {
                  cubit.changePaymentMethod(PaymentMethod.cash);
                },
              ),
              SizedBox(height: 12.h),
              PoaymentOption(
                title: 'InstaPay',
                icon: Icons.smartphone_rounded,
                selected: cubit.payment == PaymentMethod.instaPay,
                onTap: () {
                  cubit.changePaymentMethod(PaymentMethod.instaPay);
                },
              ),
              SizedBox(height: 22.h),
              CustomButton(
                text: 'Confirm order',
                width: double.infinity,
                height: 54.h,
                threeRadius: 27,
                lastRadius: 27,
                onPressed: () => _confirmOrder(context, cubit.payment),
              ),
              SizedBox(height: 8.h),
            ],
          );
        },
      ),
    );
  }
}
