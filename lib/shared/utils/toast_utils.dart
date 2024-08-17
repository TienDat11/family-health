import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ToastUtils {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void showToast(String message) {
    FToast fToast = FToast();
    fToast.init(navigatorKey.currentContext!);
    fToast.showToast(child: UIText(title: message));
  }
}
