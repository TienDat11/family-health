part of 'chips.dart';

class DefaultChip extends StatelessWidget {
  const DefaultChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.orange100,
        borderRadius: BorderRadius.circular(UISizes.square.r8),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.square.r8,
        vertical: UISizes.square.r4,
      ),
      child: UIText(
        title: context.defaultKey,
        titleColor: UIColors.orange500,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
