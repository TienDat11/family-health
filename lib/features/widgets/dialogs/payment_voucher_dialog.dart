part of 'dialogs.dart';

mixin PaymentVoucherDialogDelegate {
  void onChoose(CartEntity entity, VoucherEntity voucher);
}

class PaymentVoucherDialog extends BaseDialog {
  late PaymentVoucherDialogBloc _bloc;
  PaymentVoucherDialogDelegate? delegate;
  late CartEntity entity;

  PaymentVoucherDialog({required this.entity}) {
    _bloc = featureLocator.get<PaymentVoucherDialogBloc>();
    _bloc.add(OnInitialize());
  }

  List<VoucherEntity> _packageVouchers = [];
  set packageVouchers(List<VoucherEntity> vouchers) {
    _packageVouchers = vouchers;
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: entity.title.toUpperCase(),
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return AppBlocBuilder(
      bloc: _bloc,
      builder: (context, isLoading) {
        if (isLoading) {
          return Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16,
                vertical: UISizes.square.r16,
              ),
              itemBuilder: (_, __) {
                return LoadingSkeleton(
                  height: UISizes.height.h100,
                  width: double.maxFinite,
                  borderRadius: UISizes.square.r8,
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.square.r16);
              },
              itemCount: 10,
            ),
          );
        }

        final vouchers =
            context.select<PaymentVoucherDialogBloc, List<VoucherEntity>>(
          (b) => b.state.vouchers,
        );

        if (vouchers.isEmpty) {
          return Container(
            padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
            alignment: Alignment.center,
            child: UIText(
              title: context.sorryNoMatchingDataAvailable,
              titleColor: UIColors.text,
              titleSize: UISizes.font.sp14,
            ),
          );
        }

        return FlexibleScrollView(
          child: Column(
            children: [
              if (_packageVouchers.isNotEmpty) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: UISizes.width.w16,
                    vertical: UISizes.height.h12,
                  ),
                  decoration: BoxDecoration(
                    color: UIColors.lightBlue50,
                  ),
                  child: Row(
                    children: [
                      UIText(
                        title: "MÃ GIẢM GIÁ CỦA GÓI",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: UISizes.width.w16,
                    vertical: UISizes.square.r16,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (_, idx) {
                    return VoucherChoosenItem.lucky(
                      onChoose: () {
                        context.router.popForced();
                        delegate?.onChoose(
                          entity,
                          _packageVouchers.elementAt(idx),
                        );
                      },
                      onDetailInfo: onDetailInfo,
                      voucherEntity: _packageVouchers.elementAt(idx),
                    );
                  },
                  separatorBuilder: (_, __) {
                    return SizedBox(height: UISizes.square.r16);
                  },
                  itemCount: _packageVouchers.length,
                ),
              ],
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: UISizes.width.w16,
                  vertical: UISizes.height.h12,
                ),
                decoration: BoxDecoration(
                  color: UIColors.lightBlue50,
                ),
                child: Row(
                  children: [
                    UIText(
                      title: "MÃ GIẢM GIÁ CỦA TÔI",
                      titleColor: UIColors.text,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: UISizes.width.w16,
                  vertical: UISizes.square.r16,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, idx) {
                  return VoucherChoosenItem.discount(
                    onChoose: () {
                      context.router.popForced();
                      delegate?.onChoose(entity, vouchers.elementAt(idx));
                    },
                    onDetailInfo: onDetailInfo,
                    voucherEntity: vouchers.elementAt(idx),
                  );
                },
                separatorBuilder: (_, __) {
                  return SizedBox(height: UISizes.square.r16);
                },
                itemCount: vouchers.length,
              ),
            ],
          ),
        );
      },
    );
  }

  void onDetailInfo() {
    VoucherDetailDialog()
      ..initialize(context: contextParent)
      ..show();
  }
}
