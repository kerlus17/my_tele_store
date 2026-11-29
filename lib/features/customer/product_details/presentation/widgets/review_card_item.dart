import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/product_details/data/models/review_model.dart';

class ReviewItem extends StatelessWidget {
  const ReviewItem({
    required this.review,
    this.skew = -0.18,
    super.key,
  });

  final ReviewModel review;
  final double skew;

  String _timeAgo(DateTime? date) {
    if (date == null) {
      return 'Just now';
    }
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) {
      return 'Just now';
    }
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} min ago';
    }
    if (diff.inHours < 24) {
      return _plural(diff.inHours, 'hour');
    }
    if (diff.inDays < 7) {
      return _plural(diff.inDays, 'day');
    }
    if (diff.inDays < 30) {
      return _plural(diff.inDays ~/ 7, 'week');
    }
    if (diff.inDays < 365) {
      return _plural(diff.inDays ~/ 30, 'month');
    }
    return _plural(diff.inDays ~/ 365, 'year');
  }

  String _plural(int value, String unit) {
    return '$value $unit${value == 1 ? '' : 's'} ago';
  }

  @override
  Widget build(BuildContext context) {
    final filledStars = review.rating.round().clamp(0, 5);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
      child: Stack(
        children: [
          Positioned.fill(
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.skewX(skew),
              child: Container(
                decoration: BoxDecoration(
                  color: context.color.containerLinear1,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: context.color.cardBorder!,
                    width: 0.8,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 14.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 40.r,
                  width: 40.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.color.bluePinkLight,
                  ),
                  child: Center(
                    child: TextApp(
                      text: review.initial,
                      theme: context.textStyle.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: context.color.onAccent,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextApp(
                              text: review.userName,
                              maxLines: 1,
                              textOverflow: TextOverflow.ellipsis,
                              theme: context.textStyle.copyWith(
                                fontSize: 13.5.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: context.color.onAccent,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          TextApp(
                            text: _timeAgo(review.createdAt),
                            maxLines: 1,
                            theme: context.textStyle.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeightHelper.regular,
                              color: context.color.onAccentSoft,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 3.h),
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            Icons.star_rounded,
                            size: 15.r,
                            color: index < filledStars
                                ? context.color.ratingStar
                                : context.color.switchTrack,
                          );
                        }),
                      ),
                      SizedBox(height: 5.h),
                      TextApp(
                        text: review.comment,
                        theme: context.textStyle.copyWith(
                          fontSize: 12.5.sp,
                          fontWeight: FontWeightHelper.regular,
                          color: context.color.onAccentSoft,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
