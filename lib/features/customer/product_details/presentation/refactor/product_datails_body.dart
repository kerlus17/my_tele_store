import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_favourite_button.dart';
import 'package:tele_store/core/common/widgets/custom_share_button.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/product_details_image_slider.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/product_info_details.dart';

class ProductDatailsBody extends StatelessWidget {
  const ProductDatailsBody({required this.product, super.key});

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
                  productId: product.id.toString(),
                  productTitle: product.title ?? '',
                ),
                
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            ProductImageCardDetails(
              imgUrl: product.images!.first,
            ),
            SizedBox(height: 30.h),
            ProductInfoDetails(
              categoryName: product.category!.name ?? '',
              price: product.price ?? 0,
              title: product.title ?? '',
              rating: 3.4,
            ),
            SizedBox(height: 15.h),
            TextApp(
              text: product.description ?? '',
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
