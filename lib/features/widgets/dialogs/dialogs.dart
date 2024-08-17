import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

part 'wrong_otp_dialog.dart';
part 'succeed_reset_password_dialog.dart';

abstract class BaseDialog {
  late BuildContext contextParent;

  void initialize({required BuildContext context}) {
    contextParent = context;
  }

  Dialog build(BuildContext context);
  void show() {
    showDialog(
      barrierDismissible: false,
      context: contextParent,
      builder: (context) {
        return build(context);
      },
    );
  }
}
