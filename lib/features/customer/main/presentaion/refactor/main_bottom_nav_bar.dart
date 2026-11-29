import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/animation/animate_do.dart';
import 'package:tele_store/core/common/animation/cart_animation.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/core/enums/nav_bar_enum.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/routes/app_routes.dart';
import 'package:tele_store/core/style/images/app_images.dart';
import 'package:tele_store/features/customer/cart/presentaion/bloc/add_product_to_cart/add_product_to_cart_bloc.dart';
import 'package:tele_store/features/customer/main/presentaion/cubit/main_cubit.dart';
import 'package:tele_store/features/customer/main/presentaion/widgets/icon_tap_nav_bar.dart';
import 'package:tele_store/features/customer/main/presentaion/widgets/notification_bar_icon.dart';

class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFadeInUp(
      duration: 800,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          height: 103.h,
          width: MediaQuery.of(context).size.width,
          child: Stack(
            children: [
              Column(
                children: [
                  SizedBox(height: 15.h),
                  BlocBuilder<MainCubit, MainState>(
                    builder: (context, state) {
                      final cubit = context.read<MainCubit>();
                      return Container(
                        height: 88.h,
                        color: context.color.navBarbg,
                        child: Align(
                          alignment: Alignment.topRight,
                          child: SizedBox(
                            height: 45.h,
                            width: 300.w,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconTapNavBar(
                                    onTap: () {
                                      cubit.selectedNavBarIcons(
                                        NavBarEnum.home,
                                      );
                                    },
                                    icon: AppImages.homeTab,
                                    isSelected:
                                        cubit.navBarEnum == NavBarEnum.home,
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      cubit.selectedNavBarIcons(
                                        NavBarEnum.notifications,
                                      );
                                    },
                                    child: NotificationBarIcon(
                                      isSelected:
                                          cubit.navBarEnum ==
                                          NavBarEnum.notifications,
                                    ),
                                  ),
                                  SizedBox(
                                    key: FlyToCart.cartKey,
                                    child: ValueListenableBuilder<int>(
                                      valueListenable: FlyToCart.arrived,
                                      builder: (context, n, child) {
                                        if (n == 0) {
                                          return child!;
                                        }
                                        return child!
                                            .animate(key: ValueKey(n))
                                            .scaleXY(
                                              begin: 1,
                                              end: 1.35,
                                              duration: 120.ms,
                                            )
                                            .then()
                                            .scaleXY(
                                              begin: 1.35,
                                              end: 1,
                                              duration: 160.ms,
                                            );
                                      },
                                      child: IconTapNavBar(
                                        onTap: () {
                                          cubit.selectedNavBarIcons(
                                            NavBarEnum.cart,
                                          );
                                        },
                                        icon: AppImages.carShop,
                                        isSelected:
                                            cubit.navBarEnum == NavBarEnum.cart,
                                      ),
                                    ),
                                  ),
                                  IconTapNavBar(
                                    onTap: () {
                                      cubit.selectedNavBarIcons(
                                        NavBarEnum.favourite,
                                      );
                                    },
                                    icon: AppImages.favouritesTab,
                                    isSelected:
                                        cubit.navBarEnum ==
                                        NavBarEnum.favourite,
                                  ),
                                  IconTapNavBar(
                                    onTap: () {
                                      cubit.selectedNavBarIcons(
                                        NavBarEnum.profile,
                                      );
                                    },
                                    icon: AppImages.profileTab,
                                    isSelected:
                                        cubit.navBarEnum == NavBarEnum.profile,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),

              BlocProvider(
                create: (context) => sl<AddProductToCartBloc>(),
                child: Positioned(
                  top: -12,
                  left: -8,
                  child: GestureDetector(
                    onTap: () {
                      context.pushName(AppRoutes.orders);
                    },
                    child: Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(context.assets.bigNavBar!),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 26.h, right: 5.w), 
                        child: const Center(
                          child: Icon(
                            Icons.bike_scooter,
                            size: 26,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
