part of 'dialogs.dart';

mixin OrderCancelCompletedDialogDelegate {
  void openOrder(BuildContext context, String orderId);
  void backToHome(BuildContext context);
}

enum OrderCancelCompletedDialogType { detail, list }

class OrderCancelCompletedDialog extends BaseDialog {
  OrderCancelCompletedDialogDelegate? delegate;
  late OrderCancelCompletedDialogType type;
  final String orderId;

  OrderCancelCompletedDialog({
    this.type = OrderCancelCompletedDialogType.detail,
    required this.orderId,
  });

  void _popThen(BuildContext context, VoidCallback next) {
    final root = context.router.root;
    root.popForced();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      next();
    });
  }

  @override
  Dialog build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Padding(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              UISvgs.succeedSvg,
              height: UISizes.square.r64,
              width: UISizes.square.r64,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.succeed,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.cancelOrderSucceed,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h32),
            if (type == OrderCancelCompletedDialogType.detail) ...[
              Row(
                children: [
                  Flexible(
                    child: UIOutlinedButton(
                      onPressed: () {
                        _popThen(context, () {
                          final rootCtx =
                              context.router.root.navigatorKey.currentContext ??
                                  context;
                          delegate?.backToHome(rootCtx);
                        });
                      },
                      style: AppButtonStyle.primaryOutlineButtonStyle,
                      isFullWidth: true,
                      child: UIText(
                        title: context.backToHome,
                        titleColor: UIColors.primary,
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: UISizes.square.r16),
                  Flexible(
                    child: UIFullFillButton(
                      onPressed: () {
                        _popThen(context, () {
                          context.router.root
                              .push(OrderDetailRoute(id: orderId));
                        });
                      },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(
                        title: context.viewOrder,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            ],
            if (type == OrderCancelCompletedDialogType.list) ...[
              UIFullFillButton(
                onPressed: () {
                  _popThen(context, () {
                    context.router.root.push(OrderDetailRoute(id: orderId));
                  });
                },
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.viewOrder,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
