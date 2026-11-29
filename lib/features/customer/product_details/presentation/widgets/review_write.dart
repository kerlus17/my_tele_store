import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/bottom_sheet/custom_bottom_sheet.dart';
import 'package:tele_store/core/common/toast/show_toast.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/di/injection_container.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/serves/graphql/api_result.dart';
import 'package:tele_store/core/serves/shared_pref/pref_keys.dart';
import 'package:tele_store/core/serves/shared_pref/shared_pref.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/product_details/presentation/controller/reviews_controller.dart';
import 'package:tele_store/features/customer/profile/data/repo/profile_repo.dart';

class WriteReviewSheet extends StatefulWidget {
  const WriteReviewSheet({
    required this.productId,
    required this.productTitle,
    required this.categoryName,
    super.key,
  });

  final String productId;
  final String productTitle;
  final String categoryName;

  static void show(
    BuildContext context, {
    required String productId,
    required String productTitle,
    required String categoryName,
  }) {
    CustomBottomSheet.showModalBottomSheetContainer(
      context: context,
      backgroundColor: context.color.navBarbg,
      widget: WriteReviewSheet(
        productId: productId,
        productTitle: productTitle,
        categoryName: categoryName,
      ),
    );
  }

  @override
  State<WriteReviewSheet> createState() => _WriteReviewSheetState();
}

class _WriteReviewSheetState extends State<WriteReviewSheet> {
  static const _labels = ['', 'Poor', 'Fair', 'Good', 'Very good', 'Excellent'];

  final TextEditingController _commentController = TextEditingController();
  int _rating = 0;
  bool _loading = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final comment = _commentController.text.trim();

    if (_rating == 0) {
      ShowToast.showToastErrorTop(
        context: context,
        message: 'Please choose a rating',
      );
      return;
    }
    if (comment.isEmpty) {
      ShowToast.showToastErrorTop(
        context: context,
        message: 'Please write a comment',
      );
      return;
    }

    setState(() => _loading = true);

    try {
      final userId = SharedPref().getInt(prefKeys.userId)?.toString() ?? '';
      var userName = 'User';

      final profile = await sl<ProfileRepo>().getUserProfile();
      profile.when(
        success: (info) {
          userName = info.userName ?? 'User';
        },
        failure: (error) {},
      );

      await ReviewsController().addReview(
        productId: widget.productId,
        userId: userId,
        userName: userName,
        comment: comment,
        rating: _rating.toDouble(),
      );

      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      ShowToast.showToastSuccessTop(
        context: context,
        message: 'Thanks for your review',
      );
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => _loading = false);
      ShowToast.showToastErrorTop(
        context: context,
        message: 'Could not send your review',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
        SizedBox(height: 14.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextApp(
              text: 'Write a review',
              theme: context.textStyle.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeightHelper.bold,
                color: context.color.textColor,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                height: 32.r,
                width: 32.r,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: context.color.switchTrack!,
                    width: 0.5,
                  ),
                ),
                child: Icon(
                  Icons.close,
                  size: 18.r,
                  color: context.color.textColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        TextApp(
          text: widget.productTitle,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
          theme: context.textStyle.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeightHelper.bold,
            color: context.color.textColor,
          ),
        ),
        SizedBox(height: 2.h),
        TextApp(
          text: widget.categoryName,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
          theme: context.textStyle.copyWith(
            fontSize: 12.sp,
            fontWeight: FontWeightHelper.regular,
            color: context.color.inactive,
          ),
        ),
        SizedBox(height: 18.h),
        TextApp(
          text: 'Your rating',
          theme: context.textStyle.copyWith(
            fontSize: 12.5.sp,
            fontWeight: FontWeightHelper.regular,
            color: context.color.inactive,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            final star = index + 1;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _rating = star),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Icon(
                  Icons.star_rounded,
                  size: 40.r,
                  color: star <= _rating
                      ? context.color.ratingStar
                      : context.color.switchTrack,
                ),
              ),
            );
          }),
        ),
        SizedBox(height: 4.h),
        Center(
          child: TextApp(
            text: _labels[_rating],
            theme: context.textStyle.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeightHelper.bold,
              color: context.color.navBarSelectedTab,
            ),
          ),
        ),
        SizedBox(height: 14.h),
        TextApp(
          text: 'Your comment',
          theme: context.textStyle.copyWith(
            fontSize: 12.5.sp,
            fontWeight: FontWeightHelper.regular,
            color: context.color.inactive,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          controller: _commentController,
          maxLines: 4,
          maxLength: 300,
          style: context.textStyle.copyWith(
            fontSize: 13.sp,
            color: context.color.textColor,
          ),
          decoration: InputDecoration(
            hintText: 'Share your experience with this product',
            hintStyle: context.textStyle.copyWith(
              fontSize: 13.sp,
              color: context.color.inactive,
            ),
            counterStyle: context.textStyle.copyWith(
              fontSize: 11.sp,
              color: context.color.inactive,
            ),
            filled: true,
            fillColor: context.color.mainColor,
            contentPadding: EdgeInsets.all(14.r),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: context.color.switchTrack!,
                width: 0.8,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: context.color.bluePinkLight!,
                width: 1,
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            SizedBox(
              width: 110.w,
              child: _SkewedButton(
                label: 'Cancel',
                filled: false,
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _SkewedButton(
                label: 'Submit review',
                loading: _loading,
                onTap: _submit,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
      ],
    );
  }
}

class _SkewedButton extends StatelessWidget {
  const _SkewedButton({
    required this.label,
    required this.onTap,
    this.filled = true,
    this.loading = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool filled;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final textColor = filled
        ? context.color.onAccent
        : context.color.textColor;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: loading ? null : onTap,
      child: SizedBox(
        height: 50.h,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.skewX(-0.18),
                child: Container(
                  decoration: BoxDecoration(
                    color: filled
                        ? context.color.bluePinkLight
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    border: filled
                        ? null
                        : Border.all(
                            color: context.color.switchTrack!,
                            width: 1,
                          ),
                  ),
                ),
              ),
            ),
            if (loading)
              SizedBox(
                height: 22.r,
                width: 22.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: textColor,
                ),
              )
            else
              TextApp(
                text: label,
                maxLines: 1,
                theme: context.textStyle.copyWith(
                  fontSize: 14.5.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: textColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
