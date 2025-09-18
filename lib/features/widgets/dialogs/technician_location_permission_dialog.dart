part of 'dialogs.dart';

class TechnicianLocationPermissionDialog extends StatelessWidget {
  final VoidCallback? onReadyToEnable;

  const TechnicianLocationPermissionDialog({super.key, this.onReadyToEnable});

  static Future<T?> show<T>(
    BuildContext context, {
    VoidCallback? onReadyToEnable,
    bool useRootNavigator = false,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: true,
      useRootNavigator: useRootNavigator,
      builder: (_) =>
          TechnicianLocationPermissionDialog(onReadyToEnable: onReadyToEnable),
    );
  }

  Future<void> _openSettingsAndEnable(BuildContext context) async {
    try {
      await LocationServices().openLocationSettings();
    } catch (_) {
    } finally {
      if (context.mounted) Navigator.of(context).pop();
      onReadyToEnable?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r16)),
      child: Padding(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: UISizes.square.r64,
              height: UISizes.square.r64,
              child: SvgPicture.asset(
                UISvgs.locationSvg,
                height: UISizes.square.r48,
                width: UISizes.square.r48,
                color: UIColors.red500,
              ),
            ),
            SizedBox(height: UISizes.height.h12),
            UIText(
              title: "Cho phép dùng vị trí của bạn",
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title:
                  "Ứng dụng cần vị trí của bạn để tính khoảng cách. Chỉ KTV trong bán kính 10km mới được hiển thị đơn hàng.",
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h16),
            UIFullFillButton(
              isFullWidth: true,
              onPressed: () => _openSettingsAndEnable(context),
              style: AppButtonStyle.fulfillPrimaryButtonStyle,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: UISizes.height.h6),
                child: UIText(
                  title: "Cho phép truy cập vị trí",
                  titleColor: UIColors.white,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
