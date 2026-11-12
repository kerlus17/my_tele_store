import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tele_store/core/extentions/context_extension.dart';

class LoadingShimmer extends StatelessWidget {
  const LoadingShimmer({
    super.key,
    this.height,
    this.width,
    this.borderRadius,
  });
  final double? height;
  final double? width;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: context.color.shimmerBase!,
      highlightColor: context.color.shimmerHighlight!,
      child: Container(
        height: height,
        width: width,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: context.color.shimmerBase!.withOpacity(0.3),
          borderRadius: BorderRadius.all(
            Radius.circular(borderRadius ?? 14),
          ),
        ),
      ),
    );
  }
}
