import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tele_store/core/common/animation/animate_do.dart';
import 'package:tele_store/core/common/widgets/custom_linear_button.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/core/enums/nav_bar_enum.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/routes/app_routes.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/core/style/images/app_images.dart';
import 'package:tele_store/features/customer/cart/data/model/cart_item_model.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';
import 'package:tele_store/features/customer/cart/presentaion/controller/cart_controller.dart';
import 'package:tele_store/features/customer/cart/presentaion/widgets/clear_cart_button.dart';
import 'package:tele_store/features/customer/main/presentaion/cubit/main_cubit.dart';
import 'package:tele_store/features/customer/notifications/presentation/bloc/mark_as_read/mark_as_read_bloc.dart';
import 'package:tele_store/features/customer/notifications/presentation/widgets/mark_as_read.dart';
import 'package:tele_store/language/lang_keys.dart';

class MainCustomerAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const MainCustomerAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: context.color.mainColor,
      elevation: 0,
      title: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          final cubit = context.read<MainCubit>();
          if (cubit.navBarEnum == NavBarEnum.home) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomFadeInRight(
                  duration: 600,
                  child: TextApp(
                    text: context.translate(LangKeys.chooseProducts),
                    theme: context.textStyle.copyWith(
                      fontSize: 20.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: context.color.textColor,
                    ),
                  ),
                ),
                CustomFadeInLeft(
                  duration: 600,
                  child: CustomLinearButton(
                    onPressed: () {
                      context.pushName(AppRoutes.searchScreen);
                    },
                    child: Center(
                      child: SvgPicture.asset(AppImages.search),
                    ),
                  ),
                ),
              ],
            );
          } else if (cubit.navBarEnum == NavBarEnum.favourite) {
            return Center(
              child: CustomFadeInRight(
                duration: 800,
                child: TextApp(
                  text: 'Your Favorite',
                  theme: context.textStyle.copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: context.color.textColor,
                  ),
                ), // TextApp
              ),
            ); // CustomFadeInRight
          } else if (cubit.navBarEnum == NavBarEnum.notifications) {
            return CustomFadeInUp(
              duration: 800,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextApp(
                    text: 'Your Notifications',
                    theme: context.textStyle.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeightHelper.bold,
                      color: context.color.textColor,
                    ),
                  ),
                  BlocProvider(
                    create: (context) => sl<MarkAsReadBloc>(),
                    child: MarkAsRead(),
                  ),
                ],
              ), // TextApp
            ); // CustomFadeInRight
          } else if (cubit.navBarEnum == NavBarEnum.cart) {
            return CustomFadeInUp(
              duration: 800,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      TextApp(
                        text: 'Your cart',
                        theme: context.textStyle.copyWith(
                          fontSize: 20.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: context.color.textColor,
                        ),
                      ),
                      StreamBuilder<List<CartItemModel>>(
                        stream: CartController().getProductsFromCart(),
                        builder: (context, asyncSnapshot) {
                          final num = asyncSnapshot.data!.length;

                          return TextApp(
                            text: num.toString(),
                            theme: context.textStyle.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeightHelper.regular,
                              color: context.color.textColor,
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  BlocProvider(
                    create: (context) => sl<AddProductToCartBloc>(),
                    child: ClearCartButton(),
                  ),
                ],
              ), // TextApp
            ); // CustomFadeInRight
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(double.infinity, 70.h);
}
