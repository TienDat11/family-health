import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:table_calendar/table_calendar.dart';

part 'wrong_otp_dialog.dart';
part 'succeed_reset_password_dialog.dart';
part 'order_cancel_request_dialog.dart';
part 'order_cancel_form_dialog.dart';
part 'order_cancel_completed_dialog.dart';
part 'cart_service_item_edit_dialog.dart';

abstract class BaseDialog {
  late BuildContext contextParent;

  void initialize({required BuildContext context}) {
    contextParent = context;
  }

  Dialog build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: headerBuilder(context),
            ),
            Expanded(child: contentBuilder(context)),
          ],
        ),
      ),
    );
  }

  Widget headerBuilder(BuildContext context) {
    return const SizedBox.shrink();
  }

  Widget contentBuilder(BuildContext context) {
    return const SizedBox.shrink();
  }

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
