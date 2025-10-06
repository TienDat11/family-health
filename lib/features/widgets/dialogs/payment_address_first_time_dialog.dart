part of 'dialogs.dart';

class PaymentAddressFirstTimeDialog extends PaymentAddressAddDialog {
  PaymentAddressFirstTimeDialog() : super();

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: UISizes.square.r28,
          child: Stack(
            alignment: Alignment.center,
            children: [
              UIText(
                title: context.addAddress,
                titleSize: UISizes.font.sp18,
                fontWeight: FontWeight.w700,
                titleColor: UIColors.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Positioned(
                right: 0,
                child: GestureDetector(
                  onTap: () => context.router.popForced(),
                  child: SvgPicture.asset(UISvgs.closeSvg),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: UISizes.height.h8),
        Center(
          child: UIText(
            title: context.enterAddressInstruction,
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.text.withOpacity(0.72),
            maxLines: 3,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }
}
