import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class AddCreditPaymentScreen extends StatefulWidget {
  const AddCreditPaymentScreen({super.key});

  @override
  State<AddCreditPaymentScreen> createState() => _AddCreditPaymentScreenState();
}

class _AddCreditPaymentScreenState extends State<AddCreditPaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header:  BackTitleHeader(
        title: context.addCreditCard,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Wrap(
              direction: Axis.vertical,
              spacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.selectCreditCardType,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
                Wrap(
                  direction: Axis.horizontal,
                  spacing: UISizes.width.w12,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: UIColors.lightBlue50,
                        border: Border.all(color: UIColors.primary),
                        borderRadius: BorderRadius.all(
                          Radius.circular(UISizes.square.r12),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: UISizes.height.h8,
                        horizontal: UISizes.width.w16,
                      ),
                      child: Image.asset(
                        UIImages.visaLogo,
                        width: UISizes.square.r32,
                        height: UISizes.square.r32,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: UIColors.white,
                        border: Border.all(color: UIColors.enableBorder),
                        borderRadius: BorderRadius.all(
                          Radius.circular(UISizes.square.r12),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: UISizes.height.h8,
                        horizontal: UISizes.width.w16,
                      ),
                      child: Image.asset(
                        UIImages.masterCardLogo,
                        width: UISizes.square.r32,
                        height: UISizes.square.r32,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: UIColors.white,
                        border: Border.all(color: UIColors.enableBorder),
                        borderRadius: BorderRadius.all(
                          Radius.circular(UISizes.square.r12),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: UISizes.height.h8,
                        horizontal: UISizes.width.w16,
                      ),
                      child: Image.asset(
                        UIImages.jsbLogo,
                        width: UISizes.square.r32,
                        height: UISizes.square.r32,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UITextField(),
              ],
            ),
            Row(
              children: [
                Flexible(
                  flex: 3,
                  child: Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.expirationDate,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                        titleSize: UISizes.font.sp14,
                      ),
                      UITextField(),
                    ],
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Flexible(
                  flex: 2,
                  child: Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.cVVCode,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                        titleSize: UISizes.font.sp14,
                      ),
                      UITextField(),
                    ],
                  ),
                ),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardHolderName,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UITextField(),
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
