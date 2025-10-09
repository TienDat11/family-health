import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/pages/payment/widgets/payment_used_voucher.dart';
import 'package:glasses/features/pages/payment/widgets/ui_payment_package_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/carts/ui_cart_combo_service_item.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/vouchers/vouchers.dart';

class PaymentPackageItemList extends StatelessWidget
    with PaymentVoucherDialogDelegate, CartServiceItemTimeDialogV2Delegate {
  final PaymentBloc bloc;
  const PaymentPackageItemList({super.key, required this.bloc});

  static const double _kMaxKm = 10.0;

  double? _parseDistanceKm(String? s) {
    if (s == null) return null;
    final raw = s.toLowerCase().replaceAll('km', '').trim();
    final match = RegExp(r'([\d]+([.,]\d+)?)').firstMatch(raw);
    if (match == null) return null;
    return double.tryParse(match.group(1)!.replaceAll(',', '.'));
  }

  bool _isTooFarItem({required CartItemEntity cartItem}) {
    for (final opt in cartItem.selectedOptions) {
      final techs =
          opt.technicians ?? const <ExpertiseTechnicianDistanceEntity>[];
      for (final e in techs) {
        final km = _parseDistanceKm(e.distanceString);
        if (km != null && km > _kMaxKm) return true;
      }
    }
    return false;
  }

  bool _isBookingNow(CartItemOptionEntity opt) {
    try {
      if (opt.date == null || opt.time == null) return false;
      final parts = opt.time!.split(':');
      final h = int.tryParse(parts.elementAt(0)) ?? 0;
      final m = int.tryParse(parts.elementAt(1)) ?? 0;
      final scheduled =
          DateTime(opt.date!.year, opt.date!.month, opt.date!.day, h, m);
      final now = DateTime.now();
      final sameDay = scheduled.year == now.year &&
          scheduled.month == now.month &&
          scheduled.day == now.day;
      if (!sameDay) return false;
      final diff = scheduled.difference(now).inMinutes.abs();
      return diff <= 10;
    } catch (_) {
      return false;
    }
  }

  bool _hasInvalidTime({required CartItemEntity cartItem}) {
    for (final opt in cartItem.selectedOptions) {
      if (opt.date == null || opt.time == null) return true;
      if (_isBookingNow(opt)) continue;
      final parts = opt.time!.split(':');
      final h = int.tryParse(parts.elementAt(0)) ?? 0;
      final m = int.tryParse(parts.elementAt(1)) ?? 0;
      final scheduled =
          DateTime(opt.date!.year, opt.date!.month, opt.date!.day, h, m);
      if (scheduled.isBefore(DateTime.now())) return true;
    }
    return false;
  }

  @override
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {}

  @override
  Widget build(BuildContext context) {
    final isInitialLoading =
        context.select<PaymentBloc, bool>((b) => b.state.isInitialLoading);
    if (isInitialLoading) {
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (_, __) => Container(
          color: UIColors.white,
          padding: EdgeInsets.all(UISizes.square.r16),
          child: LoadingSkeleton(
            height: UISizes.height.h100,
            width: double.maxFinite,
            borderRadius: UISizes.square.r12,
          ),
        ),
        itemCount: 3,
      );
    }

    final entities = context
        .select<PaymentBloc, List<CartEntity>>((b) => b.state.cartEntities);
    final voucherMap = context.select<PaymentBloc, Map<String, VoucherEntity>>(
        (b) => b.state.cartVouchers);
    final packageVoucherMap =
        context.select<PaymentBloc, Map<String, List<VoucherEntity>>>(
            (b) => b.state.voucherMap);
    final currentLat =
        context.select<PaymentBloc, double?>((b) => b.state.currentLat);
    final currentLon =
        context.select<PaymentBloc, double?>((b) => b.state.currentLon);

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemBuilder: (_, idx) {
        final entity = entities.elementAt(idx);

        if (entity.type == CartType.package) {
          return Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: entity.title.toUpperCase(),
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w600,
                  titleColor: UIColors.text,
                ),
                SizedBox(height: UISizes.square.r12),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (_, jdx) {
                    final cartItem = entity.items.elementAt(jdx);
                    final isTechnicianValid =
                        !_isTooFarItem(cartItem: cartItem);
                    final isTimeValid = !_hasInvalidTime(cartItem: cartItem);

                    return UIPaymentPackageItem(
                      entity: cartItem,
                      isTechnicianValid: isTechnicianValid,
                      isTimeValid: isTimeValid,
                      onEditOption: (optIdx, opt) {
                        final tempItem = CartItemEntity(
                          id: cartItem.id,
                          thumbnail: cartItem.thumbnail,
                          title: cartItem.title,
                          selectedOptions: [opt],
                          price: cartItem.price,
                          discount: cartItem.discount,
                          numberUse: cartItem.numberUse,
                          giveMore: cartItem.giveMore,
                          isSelected: cartItem.isSelected,
                        );

                        (CartServiceItemQuickEditDialog(
                          cartEntity: entity,
                          entity: tempItem,
                          initialLat: currentLat,
                          initialLon: currentLon,
                          onApply: (item, updatedOptions) {
                            if (updatedOptions.isEmpty) return;
                            final newOpt = updatedOptions.first;
                            bloc.add(UpdateCartItemOptionAtIndexEvent(
                              cartId: entity.id,
                              itemId: cartItem.id,
                              optionIndex: optIdx,
                              option: newOpt,
                            ));
                          },
                        )..initialize(context: context))
                            .show();
                      },
                      onEditTechnician: (optIdx, opt) async {
                        final tempItem = CartItemEntity(
                          id: cartItem.id,
                          thumbnail: cartItem.thumbnail,
                          title: cartItem.title,
                          selectedOptions: [opt],
                          price: cartItem.price,
                          discount: cartItem.discount,
                          numberUse: cartItem.numberUse,
                          giveMore: cartItem.giveMore,
                          isSelected: cartItem.isSelected,
                        );

                        final localBloc =
                            featureLocator.get<CartServiceItemEditBloc>();
                        localBloc.add(CartServiceItemClearEvent());

                        final selectedOptions = [opt.clone()..numOfOption = 1];
                        final numOfOptions = <String, int>{opt.id: 1};
                        final techOfOptions = <String,
                            Map<int, List<ExpertiseTechnicianDistanceEntity>>>{
                          opt.id: {
                            0: List<ExpertiseTechnicianDistanceEntity>.from(
                                opt.technicians ?? const [])
                          }
                        };

                        localBloc.add(OnCartItemEditEvent(
                          selectedOptions: selectedOptions,
                          numOfOptions: numOfOptions,
                          hourOfOptions: const {},
                          minuteOfOptions: const {},
                          dateOfOptions: const {},
                          multiTimesOfOptions: const {},
                          techOfOptions: techOfOptions,
                        ));

                        localBloc.add(OnInitializeEvent(
                          packageServiceId: tempItem.id,
                          currentLat: currentLat,
                          currentLon: currentLon,
                        ));

                        localBloc.add(ResolveLocationEvent(
                          currentLat: currentLat,
                          currentLon: currentLon,
                        ));

                        final ok =
                            await (CartServiceItemSelectTechnicianDialogV2(
                          cartEntity: entity,
                          entity: tempItem,
                          bloc: localBloc,
                          flowMode: BookingFlowMode.purchase,
                        )..initialize(context: context))
                                .show();

                        if (ok == true) {
                          final picked = localBloc.state.techOfOptions?[opt.id]
                                  ?[0] ??
                              const <ExpertiseTechnicianDistanceEntity>[];
                          final newOpt = opt.clone()
                            ..technicians = picked
                            ..numOfOption = 1
                            ..date = opt.date
                            ..time = opt.time
                            ..timeSurcharge = opt.timeSurcharge
                            ..distanceSurcharge = 0;
                          bloc.add(UpdateCartItemOptionAtIndexEvent(
                            cartId: entity.id,
                            itemId: cartItem.id,
                            optionIndex: optIdx,
                            option: newOpt,
                          ));
                        }
                      },
                      onEditTime: (optIdx, opt) async {
                        final tempOption = opt.clone();
                        final tempItem = CartItemEntity(
                          id: cartItem.id,
                          thumbnail: cartItem.thumbnail,
                          title: cartItem.title,
                          selectedOptions: [tempOption],
                          price: cartItem.price,
                          discount: cartItem.discount,
                          numberUse: cartItem.numberUse,
                          giveMore: cartItem.giveMore,
                          isSelected: cartItem.isSelected,
                        );
                        final tempCart = CartEntity(
                          id: entity.id,
                          title: entity.title,
                          thumbnail: entity.thumbnail,
                          type: entity.type,
                          items: [tempItem],
                          surcharges: entity.surcharges,
                          usageTime: entity.usageTime,
                        );

                        final dialog = CartServiceItemSelectTimeDialogV2(
                          cartEntity: tempCart,
                          entity: tempItem,
                          flowMode: BookingFlowMode.purchase,
                          editTimeOnly: true,
                        )
                          ..initialize(context: context)
                          ..delegate =
                              _EditSingleTimeDelegate(onDone: (updatedOptions) {
                            if (updatedOptions.isEmpty) return;
                            final updated = updatedOptions.first;
                            bloc.add(UpdateCartItemOptionAtIndexEvent(
                              cartId: entity.id,
                              itemId: cartItem.id,
                              optionIndex: optIdx,
                              option: updated,
                            ));
                          });
                        await dialog.show();
                      },
                    );
                  },
                  separatorBuilder: (_, __) =>
                      SizedBox(height: UISizes.square.r12),
                  itemCount: entity.items.length,
                ),
                SizedBox(height: UISizes.square.r12),
                if (voucherMap[entity.id] == null)
                  UIOutlinedButton(
                    onPressed: () {
                      PaymentVoucherDialog(entity: entity)
                        ..initialize(context: context)
                        ..packageVouchers = packageVoucherMap[entity.id] ?? []
                        ..delegate = this
                        ..show();
                    },
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size(double.infinity, UISizes.height.h40),
                    ).merge(AppButtonStyle.primaryOutlineButtonStyle),
                    isFullWidth: false,
                    child: UIText(
                      title: context.selectPromotion,
                      titleColor: UIColors.primary,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                if (voucherMap[entity.id] != null)
                  PaymentUsedVoucher(
                    entity: voucherMap[entity.id]!,
                    onRemove: () =>
                        bloc.add(RemoveVoucherEvent(entityId: entity.id)),
                  ),
              ],
            ),
          );
        }

        return Container(
          color: UIColors.white,
          padding: EdgeInsets.all(UISizes.square.r16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: entity.title.toUpperCase(),
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.text,
              ),
              SizedBox(height: UISizes.square.r12),
              UiCartComboServiceItem(
                entity: entity,
                cartItem: entity.items.firstOrNull,
              ),
              SizedBox(height: UISizes.square.r12),
              if (voucherMap[entity.id] == null)
                UIOutlinedButton(
                  onPressed: () {
                    PaymentVoucherDialog(entity: entity)
                      ..initialize(context: context)
                      ..packageVouchers = packageVoucherMap[entity.id] ?? []
                      ..delegate = this
                      ..show();
                  },
                  style: OutlinedButton.styleFrom(
                    fixedSize: Size(double.infinity, UISizes.height.h40),
                  ).merge(AppButtonStyle.primaryOutlineButtonStyle),
                  isFullWidth: false,
                  child: UIText(
                    title: context.selectPromotion,
                    titleColor: UIColors.primary,
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              if (voucherMap[entity.id] != null)
                PaymentUsedVoucher(
                  entity: voucherMap[entity.id]!,
                  onRemove: () =>
                      bloc.add(RemoveVoucherEvent(entityId: entity.id)),
                ),
            ],
          ),
        );
      },
      separatorBuilder: (_, __) => SizedBox(height: UISizes.square.r16),
      itemCount: entities.length,
    );
  }

  @override
  void onChoose(CartEntity entity, VoucherEntity voucher) {
    bloc.add(SelectVoucherEvent(entityId: entity.id, voucher: voucher));
  }
}

class _EditSingleTimeDelegate implements CartServiceItemTimeDialogV2Delegate {
  final void Function(List<CartItemOptionEntity>) onDone;
  _EditSingleTimeDelegate({required this.onDone});

  @override
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {
    onDone(options);
  }
}
