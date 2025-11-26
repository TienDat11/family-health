import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin OrderJourneyDialogDelegate {}

class OrderJourneyDialog extends BaseDialog {
  OrderJourneyDialogDelegate? delegate;
  OrderEntity? order;

  String _two(int n) => n.toString().padLeft(2, '0');
  String _formatDateTime(DateTime? dt) {
    if (dt == null) return '—';
    final l = dt.toLocal();
    return '${_two(l.hour)}h${_two(l.minute)} ${_two(l.day)}/${_two(l.month)}/${l.year}';
  }

  Map<String, DateTime?> _collectJourneyDates(OrderEntity e) {
    final map = <String, DateTime?>{
      'daXacNhan': null,
      'dangThucHien': null,
      'hoanThanh': null,
    };
    for (final j in e.journeyOrders) {
      final k = j.status;
      if (!map.containsKey(k)) continue;
      final d = j.date;
      if (d == null) continue;
      final cur = map[k];
      if (cur == null || d.isBefore(cur)) map[k] = d;
    }
    return map;
  }

  Widget _stepRow(
    BuildContext context, {
    required String title,
    required DateTime? dt,
    Color? titleColor,
  }) {
    final isDone = dt != null;
    final iconAsset = isDone ? UIImages.timeline : UIImages.timelineDisable;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ColoredBox(
          color: UIColors.white,
          child: Image.asset(
            iconAsset,
            width: UISizes.square.r40,
            height: UISizes.square.r40,
          ),
        ),
        SizedBox(width: UISizes.width.w24),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: title,
              titleColor: UIColors.text,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: UISizes.height.h4),
            UIText(
              title: _formatDateTime(dt),
              titleColor: titleColor ??
                  (isDone ? UIColors.title : UIColors.title.withOpacity(0.5)),
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
            ),
          ],
        ),
      ],
    );
  }

  Widget _stepWithConnector(
    BuildContext context, {
    required String title,
    required DateTime? dt,
    required Color connectorColor,
    Color? titleColor,
  }) {
    return Column(
      children: [
        _stepRow(context, title: title, dt: dt, titleColor: titleColor),
        Row(
          children: [
            SizedBox(width: UISizes.square.r19),
            Container(
              width: UISizes.square.r1,
              height: UISizes.height.h24,
              color: connectorColor,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Dialog build(BuildContext context) {
    final e = order;

    final String? statusRaw = e?.statusRaw;
    final bool isComboActivationRelated = e?.type == CartType.combo &&
        (statusRaw == 'tuChoiKichHoat' ||
            statusRaw == 'daKichHoat' ||
            statusRaw == 'choKichHoat');

    if (isComboActivationRelated) {
      final DateTime? orderSuccessTime = e!.orderDate;
      final DateTime? activateTime = DateTime.tryParse(e.activateTime ?? '');

      final bool isRejected = statusRaw == 'tuChoiKichHoat';
      final bool isActivatedOrRejected = activateTime != null;

      final Color connectorColor = isActivatedOrRejected
          ? UIColors.splashGradientTop
          : UIColors.enableBorder;

      final String activateTitle = isRejected
          ? 'Đã từ chối kích hoạt dịch vụ'
          : 'Thời điểm kích hoạt dịch vụ';

      final Color activateStepColor = isRejected
          ? UIColors.red500
          : (isActivatedOrRejected
              ? UIColors.title
              : UIColors.title.withOpacity(0.5));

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
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: UIText(
                      title: context.orderJourney,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.router.popForced(),
                    child: SvgPicture.asset(UISvgs.closeSvg),
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h16),
              Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
              SizedBox(height: UISizes.height.h16),
              Column(
                children: [
                  _stepWithConnector(
                    context,
                    title: 'Thời điểm đơn hàng đặt thành công',
                    dt: orderSuccessTime,
                    connectorColor: connectorColor,
                  ),
                  _stepRow(
                    context,
                    title: activateTitle,
                    dt: activateTime,
                    titleColor: activateStepColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    final confirmDate = e?.orderDate;
    final map =
        (e != null) ? _collectJourneyDates(e) : const <String, DateTime?>{};
    final receivedDate = map['daXacNhan'];
    final inProgressDate = map['dangThucHien'];
    final doneDate = map['hoanThanh'];

    final c12 = (receivedDate != null)
        ? UIColors.splashGradientTop
        : UIColors.enableBorder;
    final c23 = (inProgressDate != null)
        ? UIColors.splashGradientTop
        : UIColors.enableBorder;
    final c34 =
        (doneDate != null) ? UIColors.splashGradientTop : UIColors.enableBorder;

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
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: UIText(
                    title: context.orderJourney,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ),
                GestureDetector(
                  onTap: () => context.router.popForced(),
                  child: SvgPicture.asset(UISvgs.closeSvg),
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
            SizedBox(height: UISizes.height.h16),
            Column(
              children: [
                _stepWithConnector(
                  context,
                  title: context.orderConfirm,
                  dt: confirmDate,
                  connectorColor: c12,
                ),
                _stepWithConnector(
                  context,
                  title: context.technicianReceived,
                  dt: receivedDate,
                  connectorColor: c23,
                ),
                _stepWithConnector(
                  context,
                  title: context.technicianInProgressed,
                  dt: inProgressDate,
                  connectorColor: c34,
                ),
                _stepRow(context, title: context.completedOrder, dt: doneDate),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
