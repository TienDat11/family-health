import 'package:fluttertoast/fluttertoast.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/global_key_utils.dart';

class ToastUtils {
  static void showToast(String message) {
    FToast fToast = FToast();
    fToast.init(GlobalKeyUtils.navigatorKey.currentContext!);
    fToast.showToast(child: UIText(title: message));
  }
}
