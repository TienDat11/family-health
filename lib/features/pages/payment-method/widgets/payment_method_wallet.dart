part of 'payment_method_item_widget.dart';

class PaymentMethodWallet extends StatefulWidget {
  final bool? isSelected;
  final OnRadioButtonChanged? onChanged;
  final FhWalletEntity? entity;

  const PaymentMethodWallet({
    super.key,
    this.isSelected,
    this.onChanged,
    this.entity,
  });

  @override
  State<PaymentMethodWallet> createState() => _PaymentMethodWalletState();
}

class _PaymentMethodWalletState extends State<PaymentMethodWallet> {
  bool _isBalanceVisible = false;

  @override
  Widget build(BuildContext context) {
    if (widget.isSelected == null) {
      return Row(
        children: [
          Image.asset(UIImages.wallet),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.familyHealthWallet,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
                SizedBox(height: UISizes.square.r8),
                Row(
                  children: [
                    UIText(
                      title: context.balance,
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                    ),
                    SizedBox(width: UISizes.square.r8),
                    BlocSelector<FhWalletBloc, FhWalletState, FhWalletEntity?>(
                      selector: (state) => state.entity,
                      builder: (_, entity) {
                        if (!_isBalanceVisible) {
                          return UIText(
                            title: context.vnd("*******"),
                            titleColor: UIColors.green500,
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp14,
                          );
                        }
                        if (entity == null) {
                          return UIText(
                            title: context.vnd(MoneyUtils.getServiceMoney(
                              price: 0,
                              discount: 0,
                            )),
                            titleColor: UIColors.green500,
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp14,
                          );
                        }
                        return UIText(
                          title: context.vnd(MoneyUtils.getServiceMoney(
                            price: entity.amount,
                            discount: 0,
                          )),
                          titleColor: UIColors.green500,
                          fontWeight: FontWeight.w600,
                          titleSize: UISizes.font.sp14,
                        );
                      },
                    ),
                    SizedBox(width: UISizes.square.r8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isBalanceVisible = !_isBalanceVisible;
                        });
                      },
                      child: SizedBox(
                        height: UISizes.square.r20,
                        width: UISizes.square.r20,
                        child: SvgPicture.asset(_isBalanceVisible
                            ? UISvgs.eyeOnSvg
                            : UISvgs.eyeOffSvg),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      );
    }
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        border: Border(
          bottom: BorderSide(width: 1.0, color: UIColors.enableBorder),
        ),
      ),
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Row(
        children: [
          UIRadioButton(
              isSelected: widget.isSelected!, onChanged: widget.onChanged),
          SizedBox(width: UISizes.square.r12),
          Image.asset(UIImages.wallet),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: UIText(
                        title: context.familyHealthWallet,
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w600,
                        titleSize: UISizes.font.sp14,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: UISizes.square.r8),
                      child: SvgPicture.asset(
                        UISvgs.editSvg,
                        colorFilter: ColorFilter.mode(
                          UIColors.text,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r8),
                Row(
                  children: [
                    UIText(
                      title: context.balance,
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                    ),
                    SizedBox(width: UISizes.square.r8),
                    UIText(
                      title: context.vnd("650.000"),
                      titleColor: UIColors.green500,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    SizedBox(width: UISizes.square.r8),
                    SizedBox(
                      height: UISizes.square.r20,
                      width: UISizes.square.r20,
                      child: SvgPicture.asset(UISvgs.eyeOffSvg),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
