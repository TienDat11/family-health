part of 'dialogs.dart';

class PaymentAddressAddDialog extends BaseDialog {
  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.address,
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
    return FlexibleScrollView(
      child: Container(
        decoration: BoxDecoration(color: UIColors.white),
        margin: EdgeInsets.only(top: UISizes.height.h16),
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: context.fullName,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.square.r8),
                  UITextField(),
                ],
              ),
              SizedBox(height: UISizes.square.r16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: context.phoneNumber,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.square.r8),
                  UITextField(),
                ],
              ),
              SizedBox(height: UISizes.square.r16),
              Column(
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: "Tỉnh/Thành phố",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: UISizes.square.r8),
                            UISelectField(),
                          ],
                        ),
                      ),
                      SizedBox(width: UISizes.square.r16),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: "Quận/Huyện",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: UISizes.square.r8),
                            UISelectField(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: UISizes.square.r16),
              Column(
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: "Phường/Xã",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: UISizes.square.r8),
                            UISelectField(),
                          ],
                        ),
                      ),
                      SizedBox(width: UISizes.square.r16),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: "Địa chỉ cụ thể",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: UISizes.square.r8),
                            UITextField(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: UISizes.square.r16),
              Row(
                children: [
                  CustomSwitch(
                    value: true,
                    onChanged: (newValue) {
                      // Handle switch change
                    },
                    width: UISizes.square.r40,
                    height: UISizes.square.r24,
                    activeColor: UIColors.primary,
                    inactiveColor: Colors.grey,
                  ),
                  SizedBox(width: UISizes.square.r8),
                  UIText(
                    title: "Đặt làm địa chỉ mặc định",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ],
              ),
              SizedBox(height: UISizes.square.r28),
              UIFullFillButton(
                onPressed: () {},
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.confirm,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final double width;
  final double height;

  const CustomSwitch({
    Key? key,
    required this.value,
    required this.onChanged,
    this.activeColor = Colors.green,
    this.inactiveColor = Colors.grey,
    this.width = 60.0,
    this.height = 30.0,
  }) : super(key: key);

  @override
  _CustomSwitchState createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: widget.value ? widget.activeColor : widget.inactiveColor,
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeIn,
              left: widget.value ? widget.width - widget.height : 0,
              child: Container(
                margin: EdgeInsets.all(widget.height * 0.1),
                width: widget.height * 0.8,
                height: widget.height * 0.8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
