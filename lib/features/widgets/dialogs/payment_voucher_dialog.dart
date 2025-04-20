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

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.voucherText(context.voucher),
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
          child: ListView.separated(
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
