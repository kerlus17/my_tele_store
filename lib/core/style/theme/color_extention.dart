import 'package:flutter/material.dart';
import 'package:tele_store/core/style/colors/colors_dark.dart';
import 'package:tele_store/core/style/colors/colors_light.dart';

class MyColors extends ThemeExtension<MyColors> {
  const MyColors({
    required this.mainColor,
    required this.bluePinkDark,
    required this.bluePinkLight,
    required this.textColor,
    required this.textFormBorder,
    required this.navBarbg,
    required this.navBarSelectedTab,
    required this.containerShadow1,
    required this.containerShadow2,
    required this.containerLinear1,
    required this.containerLinear2,
    required this.onAccent,
    required this.onAccentSoft,
    required this.inactive,
    required this.error,
    required this.success,
    required this.warning,
    required this.scrim,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.switchTrack,
    required this.cardBorder,
    required this.ratingStar,
  });

  final Color? mainColor;
  final Color? bluePinkDark;
  final Color? bluePinkLight;
  final Color? textColor;
  final Color? textFormBorder;
  final Color? navBarbg;
  final Color? navBarSelectedTab;
  final Color? containerShadow1;
  final Color? containerShadow2;
  final Color? containerLinear1;
  final Color? containerLinear2;
  final Color? onAccent;
  final Color? onAccentSoft;
  final Color? inactive;
  final Color? error;
  final Color? success;
  final Color? warning;
  final Color? scrim;
  final Color? shimmerBase;
  final Color? shimmerHighlight;
  final Color? switchTrack;
  final Color? cardBorder;
  final Color? ratingStar;

  @override
  ThemeExtension<MyColors> copyWith({
    Color? mainColor,
    Color? bluePinkDark,
    Color? bluePinkLight,
    Color? textColor,
    Color? textFormBorder,
    Color? navBarbg,
    Color? navBarSelectedTab,
    Color? containerShadow1,
    Color? containerShadow2,
    Color? containerLinear1,
    Color? containerLinear2,
    Color? onAccent,
    Color? onAccentSoft,
    Color? inactive,
    Color? error,
    Color? success,
    Color? warning,
    Color? scrim,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? switchTrack,
    Color? cardBorder,
    Color? ratingStar,
  }) {
    return MyColors(
      mainColor: mainColor ?? this.mainColor,
      bluePinkDark: bluePinkDark ?? this.bluePinkDark,
      bluePinkLight: bluePinkLight ?? this.bluePinkLight,
      textColor: textColor ?? this.textColor,
      textFormBorder: textFormBorder ?? this.textFormBorder,
      navBarbg: navBarbg ?? this.navBarbg,
      navBarSelectedTab: navBarSelectedTab ?? this.navBarSelectedTab,
      containerShadow1: containerShadow1 ?? this.containerShadow1,
      containerShadow2: containerShadow2 ?? this.containerShadow2,
      containerLinear1: containerLinear1 ?? this.containerLinear1,
      containerLinear2: containerLinear2 ?? this.containerLinear2,
      onAccent: onAccent ?? this.onAccent,
      onAccentSoft: onAccentSoft ?? this.onAccentSoft,
      inactive: inactive ?? this.inactive,
      error: error ?? this.error,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      scrim: scrim ?? this.scrim,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      switchTrack: switchTrack ?? this.switchTrack,
      cardBorder: cardBorder ?? this.cardBorder,
      ratingStar: ratingStar ?? this.ratingStar,
    );
  }

  @override
  ThemeExtension<MyColors> lerp(
    covariant ThemeExtension<MyColors>? other,
    double t,
  ) {
    if (other is! MyColors) {
      return this;
    }
    return MyColors(
      mainColor: Color.lerp(mainColor, other.mainColor, t),
      bluePinkDark: Color.lerp(bluePinkDark, other.bluePinkDark, t),
      bluePinkLight: Color.lerp(bluePinkLight, other.bluePinkLight, t),
      textColor: Color.lerp(textColor, other.textColor, t),
      textFormBorder: Color.lerp(textFormBorder, other.textFormBorder, t),
      navBarbg: Color.lerp(navBarbg, other.navBarbg, t),
      navBarSelectedTab: Color.lerp(
        navBarSelectedTab,
        other.navBarSelectedTab,
        t,
      ),
      containerShadow1: Color.lerp(containerShadow1, other.containerShadow1, t),
      containerShadow2: Color.lerp(containerShadow2, other.containerShadow2, t),
      containerLinear1: Color.lerp(containerLinear1, other.containerLinear1, t),
      containerLinear2: Color.lerp(containerLinear2, other.containerLinear2, t),
      onAccent: Color.lerp(onAccent, other.onAccent, t),
      onAccentSoft: Color.lerp(onAccentSoft, other.onAccentSoft, t),
      inactive: Color.lerp(inactive, other.inactive, t),
      error: Color.lerp(error, other.error, t),
      success: Color.lerp(success, other.success, t),
      warning: Color.lerp(warning, other.warning, t),
      scrim: Color.lerp(scrim, other.scrim, t),
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t),
      shimmerHighlight: Color.lerp(shimmerHighlight, other.shimmerHighlight, t),
      switchTrack: Color.lerp(switchTrack, other.switchTrack, t),
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t),
      ratingStar: Color.lerp(ratingStar, other.ratingStar, t),
    );
  }

  static const MyColors dark = MyColors(
    mainColor: ColorsDark.mainColor,
    bluePinkDark: ColorsDark.pinkDark,
    bluePinkLight: ColorsDark.pink,
    textColor: ColorsDark.white,
    textFormBorder: ColorsDark.pinkLight,
    navBarbg: ColorsDark.navBarDark,
    navBarSelectedTab: ColorsDark.pinkLight,
    containerShadow1: ColorsDark.black1,
    containerShadow2: ColorsDark.black2,
    containerLinear1: ColorsDark.black1,
    containerLinear2: ColorsDark.black2,
    onAccent: ColorsDark.white,
    onAccentSoft: ColorsDark.textSoft,
    inactive: ColorsDark.textMuted,
    error: ColorsDark.error,
    success: ColorsDark.success,
    warning: ColorsDark.warning,
    scrim: ColorsDark.black,
    shimmerBase: ColorsDark.navBarDark,
    shimmerHighlight: ColorsDark.border,
    switchTrack: ColorsDark.border,
    cardBorder: ColorsDark.pink,
    ratingStar: ColorsDark.pinkLight,
  );

  static const MyColors light = MyColors(
    mainColor: ColorsLight.mainColor,
    bluePinkDark: ColorsLight.pinkDark,
    bluePinkLight: ColorsLight.pinkLight,
    textColor: ColorsLight.black,
    textFormBorder: ColorsLight.pinkLight,
    navBarbg: ColorsLight.mainColor,
    navBarSelectedTab: ColorsLight.pinkDark,
    containerShadow1: ColorsLight.white,
    containerShadow2: ColorsLight.white,
    containerLinear1: ColorsLight.pinkDark,
    containerLinear2: ColorsLight.pinkLight,
    onAccent: ColorsLight.white,
    onAccentSoft: ColorsLight.pinkSurface,
    inactive: ColorsLight.grey,
    error: ColorsLight.error,
    success: ColorsLight.success,
    warning: ColorsLight.warning,
    scrim: ColorsLight.black,
    shimmerBase: ColorsLight.border,
    shimmerHighlight: ColorsLight.pinkSurface,
    switchTrack: ColorsLight.border,
    cardBorder: ColorsLight.pinkSoft,
    ratingStar: ColorsLight.pinkSoft,
  );
}
