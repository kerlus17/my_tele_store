import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/common/widgets/custom_text.dart';
import 'package:tele_store/core/extentions/context_extension.dart';
import 'package:tele_store/core/style/fonts/font_weight_helper.dart';
import 'package:tele_store/features/customer/order/data/order_model.dart';

class OrderActionsBar extends StatelessWidget {
  const OrderActionsBar({
    required this.status,
    required this.onCancel,
    required this.onNext,
    this.loading = false,
    this.skew = -0.18,
    super.key,
  });

  final OrderStatus status;
  final VoidCallback onCancel;
  final VoidCallback onNext;
  final bool loading;
  final double skew;

  @override
  Widget build(BuildContext context) {
    if (status.isDelivered) {
      return const SizedBox.shrink();
    }

    final color = context.color;
    final nextLabel = status.isPending
        ? 'Mark as on the way'
        : 'Mark as delivered';
    final nextIcon = status.isPending
        ? Icons.local_shipping_outlined
        : Icons.check_rounded;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(22.w, 10.h, 22.w, 12.h),
        child: Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: loading ? null : onCancel,
              child: SizedBox(
                height: 50.h,
                width: 96.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.skewX(skew),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: color.switchTrack!,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                    TextApp(
                      text: 'Cancel',
                      theme: context.textStyle.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: color.onAccentSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: loading ? null : onNext,
                child: SizedBox(
                  height: 50.h,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.skewX(skew),
                          child: Container(
                            decoration: BoxDecoration(
                              color: color.bluePinkLight,
                              borderRadius: BorderRadius.circular(14),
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
                            color: color.onAccent,
                          ),
                        )
                      else
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(nextIcon, size: 20.r, color: color.onAccent),
                            SizedBox(width: 8.w),
                            TextApp(
                              text: nextLabel,
                              maxLines: 1,
                              theme: context.textStyle.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: color.onAccent,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
