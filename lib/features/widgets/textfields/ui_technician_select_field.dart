part of 'textfields.dart';

class UITechnicianSelectField extends StatefulWidget {
  final TechnicianEntity? technician;
  final OnValidated? validator;
  final TextEditingController? controller;
  final String? text;

  const UITechnicianSelectField({
    super.key,
    this.validator,
    this.controller,
    this.technician,
    this.text ,
  });

  @override
  State<UITechnicianSelectField> createState() =>
      _UITechnicianSelectFieldState();
}

class _UITechnicianSelectFieldState extends State<UITechnicianSelectField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: UISizes.height.h48,
      decoration: BoxDecoration(
        color: UIColors.white,
        border: Border.all(color: UIColors.enableBorder),
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      padding: EdgeInsets.only(
        top: UISizes.height.h8,
        bottom: UISizes.height.h8,
        left: UISizes.square.r12,
        right: UISizes.square.r8,
      ),
      child: Row(
        children: [
          UIText(
            title: widget.text ?? context.choose,
            titleColor: UIColors.hint,
            fontWeight: FontWeight.w500,
            titleSize: UISizes.font.sp14,
          ),
          const Spacer(),
          SizedBox(width: UISizes.square.r12),
          GestureDetector(
            onTap: () {},
            child: Container(
              height: UISizes.height.h24,
              width: UISizes.width.w24,
              margin: EdgeInsets.only(top: UISizes.height.h4),
              child: RotatedBox(
                quarterTurns: 1,
                child: SvgPicture.asset(
                  UISvgs.arrowRightSvg,
                  colorFilter: ColorFilter.mode(
                    UIColors.text,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
