import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment/widgets/payment_bottom_bar.dart';
import 'package:glasses/features/pages/payment/widgets/payment_detail_method_widget.dart';
import 'package:glasses/features/pages/payment/widgets/payment_detail_price_widget.dart';
import 'package:glasses/features/pages/payment/widgets/payment_package_item_list.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with
        PaymentBottomBarInterface,
        PaymentConfirmDialogDelegate,
        PaymentDepositDialogDelegate {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.pay),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
              child: Wrap(
                runSpacing: UISizes.square.r16,
                children: const [
                  PaymentAddressWidget(),
                  PaymentPackageItemList(),
                  PaymentPackageItemList(),
                  PaymentDetailMethodWidget(),
                  PaymentDetailPriceWidget(),
                ],
              ),
            ),
          ),
          PaymentBottomBar(
            confirmCheckout: confirmCheckout,
          ),
        ],
      ),
    );
  }

  @override
  void confirmCheckout() {
    // PaymentConfirmDialog()
    //   ..initialize(context: context)
    //   ..delegate = this
    //   ..show();
    PaymentDepositDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelPressed() {}

  @override
  void onClosePressed() {
    context.router.push(const PaymentSuccessRoute());
  }

  @override
  void onDepositPayment() {
    context.router.push(const PaymentDepositSuccessRoute());
  }
}

class PaymentAddressWidget extends StatelessWidget {
  const PaymentAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.address,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primaryColor,
          ),
          SizedBox(height: UISizes.square.r12),
          Row(
            children: [
              UIText(
                title: "Thu Duyên Nguyễn",
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(width: UISizes.square.r8),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  context.router.push(const PaymentAddressRoute());
                },
                child: SvgPicture.asset(
                  UISvgs.editSvg,
                  colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title: "0932420899",
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title: "35  Thái Phiên, Phước Ninh, Hải Châu, Đà Nẵng",
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
        ],
      ),
    );
  }
}
