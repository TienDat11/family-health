import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class AddBankPaymentScreen extends StatefulWidget {
  const AddBankPaymentScreen({super.key});

  @override
  State<AddBankPaymentScreen> createState() => _AddBankPaymentScreenState();
}

class _AddBankPaymentScreenState extends State<AddBankPaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: const BackTitleHeader(title: "Thêm ngân hàng"),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.bank,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UISelectField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardholderName,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UITextField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardAccountNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UITextField(),
              ],
            ),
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
                  title: "Đặt làm tài khoản thanh toán mặc định",
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.height.h12),
              child: UIFullFillButton(
                onPressed: () {},
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: "Xác nhận thêm",
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
