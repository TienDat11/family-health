part of 'dialogs.dart';

mixin HourPickerDialogDelegate {
  void onChoose(int value);
}

class HourPickerDialog extends BaseDialog {
  final int hourSelected;
  HourPickerDialogDelegate? delegate;

  HourPickerDialog({
    required this.hourSelected,
  });

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.selectTime,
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
    return SizedBox(
      height: 300,
      child: ListView.builder(
        itemBuilder: (_, idx) {
          return GestureDetector(
            onTap: () {
              delegate?.onChoose(idx);
              contextParent.router.popForced();
            },
            child: Container(
              height: UISizes.height.h56,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w24,
              ),
              decoration: BoxDecoration(
                color: hourSelected == idx
                    ? UIColors.primary.withOpacity(0.5)
                    : UIColors.white,
              ),
              child: UIText(
                title: idx.toString(),
                fontWeight: FontWeight.w700,
                titleColor:
                    hourSelected != idx ? UIColors.black : UIColors.white,
              ),
            ),
          );
        },
        itemCount: 24,
      ),
    );
  }
}
