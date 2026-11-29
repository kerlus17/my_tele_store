import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/product_details/data/models/review_model.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/review_card_item.dart';


class ReviewsBox extends StatelessWidget {
  const ReviewsBox({
    required this.reviews,
    required this.onWriteReview,
    this.onSeeAll,
    this.maxVisible = 3,
    this.skew = -0.18,
    super.key,
  });

  final List<ReviewModel> reviews;
  final VoidCallback onWriteReview;
  final VoidCallback? onSeeAll;
  final int maxVisible;
  final double skew;

  @override
  Widget build(BuildContext context) {
    final stats = ReviewsStats.fromReviews(reviews);
    final visibleReviews = reviews.take(maxVisible).toList();

    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 14.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: context.color.navBarbg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: context.color.switchTrack!,
          width: 0.8,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    TextApp(
                      text: 'Reviews',
                      theme: context.textStyle.copyWith(
                        fontSize: 17.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: context.color.textColor,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 9.w,
                        vertical: 1.h,
                      ),
                      decoration: BoxDecoration(
                        color: context.color.containerLinear1,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextApp(
                        text: '${stats.total}',
                        theme: context.textStyle.copyWith(
                          fontSize: 11.5.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: context.color.onAccent,
                        ),
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onWriteReview,
                  child: SizedBox(
                    height: 34.h,
                    width: 126.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.skewX(skew),
                            child: Container(
                              decoration: BoxDecoration(
                                color: context.color.bluePinkLight,
                                borderRadius: BorderRadius.circular(11),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.edit_outlined,
                              size: 15.r,
                              color: context.color.onAccent,
                            ),
                            SizedBox(width: 6.w),
                            TextApp(
                              text: 'Write review',
                              maxLines: 1,
                              theme: context.textStyle.copyWith(
                                fontSize: 10.5.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: context.color.onAccent,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextApp(
                      text: stats.average.toStringAsFixed(1),
                      theme: context.textStyle.copyWith(
                        fontSize: 40.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: context.color.textColor,
                        height: 1.1,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(5, (index) {
                        return Icon(
                          Icons.star_rounded,
                          size: 15.r,
                          color: index < stats.average.round()
                              ? context.color.ratingStar
                              : context.color.switchTrack,
                        );
                      }),
                    ),
                    SizedBox(height: 4.h),
                    TextApp(
                      text: '${stats.total} reviews',
                      theme: context.textStyle.copyWith(
                        fontSize: 11.5.sp,
                        fontWeight: FontWeightHelper.regular,
                        color: context.color.inactive,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 22.w),
                Expanded(
                  child: Column(
                    children: [5, 4, 3, 2, 1].map((star) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 3.h),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 10.w,
                              child: TextApp(
                                text: '$star',
                                theme: context.textStyle.copyWith(
                                  fontSize: 11.5.sp,
                                  fontWeight: FontWeightHelper.regular,
                                  color: context.color.inactive,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Stack(
                                  children: [
                                    Container(
                                      height: 6.h,
                                      color: context.color.switchTrack,
                                    ),
                                    FractionallySizedBox(
                                      widthFactor: stats.percentOf(star),
                                      child: Container(
                                        height: 6.h,
                                        color: context.color.ratingStar,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          Divider(
            height: 0.5,
            thickness: 0.5,
            color: context.color.switchTrack,
          ),
          SizedBox(height: 10.h),
          if (visibleReviews.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: TextApp(
                text: 'No reviews yet',
                theme: context.textStyle.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeightHelper.regular,
                  color: context.color.inactive,
                ),
              ),
            )
          else
            ...visibleReviews.map((review) => ReviewItem(review: review)),
          if (reviews.length > maxVisible)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onSeeAll,
              child: Padding(
                padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
                child: TextApp(
                  text: 'See all ${reviews.length} reviews',
                  theme: context.textStyle.copyWith(
                    fontSize: 13.sp,
                    fontWeight: FontWeightHelper.bold,
                    color: context.color.navBarSelectedTab,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}