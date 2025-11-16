import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/techorder/widgets/ui_technician_order_package_item.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';

mixin TechnicianOrderItemInterface {
  void onTakeReview();
  Future<void> onReOrder();
}

class TechnicianOrderItem extends StatefulWidget {
  final TechnicianOrderEntity entity;
  final VoidCallback? onItemPressed;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final DateTime? expirationTime;
  final VoidCallback? onExpired;

  const TechnicianOrderItem({
    super.key,
    required this.entity,
    this.onItemPressed,
    this.onCancel,
    this.onConfirm,
    this.expirationTime,
    this.onExpired,
  });

  @override
  State<TechnicianOrderItem> createState() => _TechnicianOrderItemState();
}

class _TechnicianOrderItemState extends State<TechnicianOrderItem>
    with TechnicianOrderItemInterface, OrderStatusMixin {
  Timer? _timer;
  Duration? _remainingTime;
  bool _isExpired = false;

  @override
  void initState() {
    super.initState();
    if (widget.expirationTime != null) {
      _remainingTime = widget.expirationTime!.difference(DateTime.now());
      if (_remainingTime!.isNegative || _remainingTime == Duration.zero) {
        _remainingTime = Duration.zero;
        _isExpired = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onExpired?.call();
          }
        });
      } else {
        _startTimer();
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final newRemaining = widget.expirationTime!.difference(now);

      if (newRemaining.isNegative || newRemaining.inSeconds <= 0) {
        if (mounted) {
          setState(() {
            _remainingTime = Duration.zero;
            _isExpired = true;
            _timer?.cancel();
          });
          widget.onExpired?.call();
        } else {
          _timer?.cancel();
        }
      } else {
        if (mounted) {
          setState(() {
            _remainingTime = newRemaining;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    if (widget.entity.type == CartType.package) {
      return GestureDetector(
        onTap: widget.onItemPressed,
        child: Container(
          decoration: BoxDecoration(
            color: UIColors.white,
            boxShadow: [
              BoxShadow(
                color: UIColors.black.withOpacity(0.04),
                blurRadius: UISizes.square.r12,
              ),
            ],
            borderRadius: BorderRadius.circular(UISizes.square.r12),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(UISizes.square.r12),
                    decoration: BoxDecoration(color: UIColors.primary),
                    child: Row(
                      children: [
                        Expanded(
                          child: UIText(
                            title: widget.entity.title.toUpperCase(),
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp16,
                          ),
                        ),
                        // if (widget.expirationTime == null)
                        //   GestureDetector(
                        //     onTap: onTakeReview,
                        //     child: Row(
                        //       children: [
                        //         UIText(
                        //           title: context.takeReview,
                        //           titleColor: UIColors.white,
                        //           fontWeight: FontWeight.w500,
                        //           titleSize: UISizes.font.sp14,
                        //         ),
                        //         SizedBox(width: UISizes.square.r8),
                        //         SvgPicture.asset(UISvgs.editSvg),
                        //       ],
                        //     ),
                        //   ),
                      ],
                    ),
                  ),
                  ListView.separated(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (_, idx) {
                      final service = widget.entity.services!.elementAt(idx);
                      return ListView.separated(
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (_, jdx) {
                          return Padding(
                            padding: EdgeInsets.all(UISizes.square.r12),
                            child: UITechnicianOrderPackageItem(
                              order: widget.entity,
                              package: service,
                              option: service.serviceTypes.elementAt(jdx),
                              address: widget.entity.address,
                            ),
                          );
                        },
                        separatorBuilder: (_, __) => Divider(
                          color: UIColors.enableBorder,
                          height: UISizes.height.h1,
                        ),
                        itemCount: service.serviceTypes.length,
                      );
                    },
                    separatorBuilder: (_, __) => Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    itemCount: widget.entity.services?.length ?? 0,
                  ),
                  if (widget.entity.status == OrderStatus.ordered) ...[
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Padding(
                      padding: EdgeInsets.all(UISizes.square.r12),
                      child: Column(
                        children: [
                          if (_remainingTime != null &&
                              _remainingTime!.inSeconds > 0) ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                UIText(
                                  title: '${context.remainingTime}: ',
                                  titleColor: UIColors.text,
                                  titleSize: UISizes.font.sp12,
                                ),
                                UIText(
                                  title: _formatDuration(_remainingTime!),
                                  titleColor: UIColors.text,
                                  titleSize: UISizes.font.sp12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            SizedBox(height: UISizes.height.h12),
                          ],
                          Row(
                            children: [
                              Expanded(child: _buildCancelActionButton(context)),
                              SizedBox(width: UISizes.width.w16),
                              Expanded(child: _buildConfirmActionButton(context)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ]
                ],
              )
            ],
          ),
        ),
      );
    }

    return Container();
  }

  Widget _buildCancelActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: _isExpired ? null : onCancelOrder,
      style: AppButtonStyle.cancelOutlineButtonStyle,
      isFullWidth: true,
      child: UIText(
        title: context.cancelOrder,
        titleColor: UIColors.red500,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildConfirmActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: _isExpired ? null : onConfirmOrder,
      style: AppButtonStyle.primaryOutlineButtonStyle,
      isFullWidth: true,
      child: UIText(
        title: context.confirm,
        titleColor: UIColors.primary,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  void onTakeReview() {}

  void onCancelOrder() {
    widget.onCancel?.call();
  }

  void onConfirmOrder() {
    widget.onConfirm?.call();
  }

  @override
  Future<void> onReOrder() {
    return Future.value();
  }
}
