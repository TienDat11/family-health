import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/global_key_utils.dart';
import 'package:toastification/toastification.dart';

class ToastUtils {
  static void showToast(String message) {
    FToast fToast = FToast();
    fToast.init(GlobalKeyUtils.navigatorKey.currentContext!);
    fToast.showToast(child: UIText(title: message));
  }

  static void show(BuildContext context, {required String message}) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      title: Text('Component updates available.'),
      description: Text('Component updates available.'),
      backgroundColor:
          Colors.green, // Custom background color to match the style
      closeButtonShowType: CloseButtonShowType.none,
      borderRadius: BorderRadius.circular(20), // Rounded corners
      alignment: Alignment.topCenter, // Position on the screen
    );
  }

  static void toast(BuildContext context, {required String message}) {
    FToast fToast = FToast();
    fToast.init(context);
    fToast.showToast(child: UIText(title: message));
  }
}
