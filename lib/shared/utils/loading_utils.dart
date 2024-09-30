import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class LoadingUtils {
  static OverlayEntry? _overlayEntry;

  static void show(BuildContext context) {
    LogUtils.methodIn();
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Container(
          color: UIColors.black.withOpacity(0.65),
          child: Center(
            child: CircularProgressIndicator(
              color: UIColors.primary,
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
