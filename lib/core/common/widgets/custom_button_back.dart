

import 'package:flutter/material.dart';
import 'package:tele_store/core/common/widgets/custom_button2.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({this.onTap, super.key});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomSquareIconButton(
      icon: Icons.arrow_back,
      onTap: onTap ?? () => Navigator.of(context).pop(),
    );
  }
}