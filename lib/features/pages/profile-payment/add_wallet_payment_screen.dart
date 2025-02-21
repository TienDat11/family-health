import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class AddWalletPaymentScreen extends StatefulWidget {
  const AddWalletPaymentScreen({super.key});

  @override
  State<AddWalletPaymentScreen> createState() => _AddWalletPaymentScreenState();
}

class _AddWalletPaymentScreenState extends State<AddWalletPaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header:  BackTitleHeader(
        title: context.familyHealthWallet,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.ownerName,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UITextField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.phoneNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UITextField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.citizenIDNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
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
                  title: context.setAsDefaultPaymentAccount,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: UISizes.height.h12),
              child: UIFullFillButton(
                onPressed: () {
                  // delegate?.onDialogConfirmPressed();
                  // context.router.popForced();
                },
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.addNewConfirm,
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
