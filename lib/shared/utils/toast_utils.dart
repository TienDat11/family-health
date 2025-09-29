import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/global_key_utils.dart';
import 'package:toastification/toastification.dart';

class ToastUtils {
  static void showToast(String message) {
    FToast fToast = FToast();
    fToast.init(GlobalKeyUtils.navigatorKey.currentContext!);
    fToast.showToast(child: UIText(title: message));
  }

  static void showSuccess(
    BuildContext context, {
    required String message,
  }) {
    return show(
      context,
      title: "Xử lý thành công!",
      message: message,
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );
  }

  static void show(
    BuildContext context, {
    String? title,
    required String message,
    Color? bgColor,
    Color? prColor,
  }) {
    Color backgroundColor = bgColor ?? UIColors.red300;
    Color primaryColor = prColor ?? UIColors.red500;
    toastification.dismissAll();
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flat,
      autoCloseDuration: const Duration(seconds: 5),
      title: UIText(
        title: title ?? "Đã có lỗi xảy ra!",
        titleSize: UISizes.font.sp16,
      ),
      description: UIText(
        title: message,
        titleSize: UISizes.font.sp13,
      ),
      alignment: Alignment.topRight,
      direction: TextDirection.ltr,
      animationDuration: const Duration(milliseconds: 300),
      icon: const Icon(Icons.error),
      showIcon: true,
      primaryColor: primaryColor,
      backgroundColor: backgroundColor,
      showProgressBar: false,
      closeButtonShowType: CloseButtonShowType.onHover,
      closeOnClick: false,
      dragToClose: true,
    );
  }

  static void toast(BuildContext context, {required String message}) {
    FToast fToast = FToast();
    fToast.init(context);
    fToast.showToast(child: UIText(title: message));
  }
}
