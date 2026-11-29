import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tele_store/core/extentions/context_extension.dart';

class CustomSquareIconButton extends StatelessWidget {
  const CustomSquareIconButton({
    required this.icon,
    required this.onTap,
    this.size = 38,
    super.key,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: size.r,
        width: size.r,
        decoration: BoxDecoration(
          color: context.color.navBarbg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: context.color.switchTrack!,
            width: 0.5,
          ),
        ),
        child: Icon(
          icon,
          size: (size * 0.5).r,
          color: context.color.textColor,
        ),
      ),
    );
  }
}
