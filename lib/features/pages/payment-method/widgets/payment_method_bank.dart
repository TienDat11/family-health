part of 'payment_method_item_widget.dart';

class PaymentMethodBank extends StatelessWidget {
  final bool? isSelected;
  final UserBankEntity? entity;
  final OnRadioButtonChanged? onChanged;

  const PaymentMethodBank({
    super.key,
    this.isSelected,
    this.onChanged,
    this.entity,
  });

  @override
  Widget build(BuildContext context) {
    if (isSelected == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildBankImage(),
              SizedBox(width: UISizes.square.r12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: entity?.account ?? '',
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    SizedBox(height: UISizes.square.r8),
                    UIText(
                      title: entity?.name ?? '',
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                ),
              )
            ],
          ),
          if (entity?.isDefault ?? false) ...[
            SizedBox(height: UISizes.height.h12),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w8,
                vertical: UISizes.height.h4,
              ),
              decoration: BoxDecoration(
                color: UIColors.orange50,
                borderRadius: BorderRadius.circular(UISizes.square.r8),
              ),
              child: UIText(
                title: context.defaultKey,
                titleColor: UIColors.orange500,
              ),
            ),
          ],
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
          UIRadioButton(isSelected: isSelected!, onChanged: onChanged),
          SizedBox(width: UISizes.square.r12),
          _buildBankImage(),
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
                        title: entity?.account ?? '',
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
                UIText(
                  title: entity?.name ?? '',
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBankImage() {
    if (entity?.type == UserBankType.bank &&
        entity?.bank.toUpperCase() == PaymentBankType.techcombank.value) {
      return Image.asset(
        UIImages.techcombank,
        width: UISizes.square.r48,
        height: UISizes.square.r48,
        fit: BoxFit.cover,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank.toUpperCase() == PaymentBankType.vietcombank.value) {
      return Image.asset(
        UIImages.vietcombank,
        width: UISizes.square.r48,
        height: UISizes.square.r48,
        fit: BoxFit.cover,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank.toUpperCase() == PaymentBankType.vietinbank.value) {
      return Image.asset(
        UIImages.vietinbank,
        width: UISizes.square.r48,
        height: UISizes.square.r48,
        fit: BoxFit.cover,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank.toUpperCase() == PaymentBankType.vib.value) {
      return Image.asset(
        UIImages.vib,
        width: UISizes.square.r48,
        height: UISizes.square.r48,
        fit: BoxFit.cover,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank.toUpperCase() == PaymentBankType.bidv.value) {
      return Image.asset(
        UIImages.bidv,
        width: UISizes.square.r48,
        height: UISizes.square.r48,
        fit: BoxFit.cover,
      );
    }
    return SizedBox(
      width: UISizes.square.r48,
      height: UISizes.square.r48,
    );
  }
}
