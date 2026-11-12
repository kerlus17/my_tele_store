import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tele_store/core/extentions/context_extension.dart';

class ShowToast {
  const ShowToast._();

  static void showToastErrorTop({
    required BuildContext context,
    required String message,
    int? seconds,
  }) =>
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: seconds ?? 3,
        backgroundColor: context.color.error,
        textColor: context.color.onAccent,
        fontSize: 16.sp,
      );

  static void showToastSuccessTop({
    required BuildContext context,
    required String message,
    int? seconds,
  }) =>
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: seconds ?? 1,
        backgroundColor: context.color.success,
        textColor: context.color.onAccent,
        fontSize: 16.sp,
      );
}
