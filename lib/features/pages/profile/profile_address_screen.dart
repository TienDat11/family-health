import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/profile-address/profile_edit_address_screen.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/address/add_new_payment_address_button.dart';
import 'package:glasses/features/widgets/address/payment_address_item.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class ProfileAddressScreen extends StatefulWidget {
  const ProfileAddressScreen({super.key});

  @override
  State<ProfileAddressScreen> createState() => _ProfileAddressScreenState();
}

class _ProfileAddressScreenState extends State<ProfileAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.address),
      body: _buildAddressBody(),
    );
  }

  Widget _buildAddressBody() {
    return FlexibleScrollView(
      padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
      child: Column(
        children: [
          ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) {
              return PaymentAddressItem(
                isDefault: idx == 1,
                editable: true,
                onEditPressed: () {
                  context.router.push(const ProfileEditAddressRoute());
                },
              );
            },
            separatorBuilder: (_, __) {
              return Divider(
                color: UIColors.enableBorder,
                height: UISizes.height.h1,
              );
            },
            itemCount: 10,
          ),
          AddNewPaymentAddressButton(
            onAddAddressPressed: _onAddAddressPressed,
          ),
        ],
      ),
    );
  }

  void _onAddAddressPressed() {
    context.router.push(const ProfileAddAddressRoute());
  }

  Widget _buildEmptyBody() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w32,
        vertical: UISizes.height.h58,
      ),
      child: Column(
        children: [
          SvgPicture.asset(UISvgs.mapSvg),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: "Bạn chưa thêm địa chỉ nào.\nVui lòng thêm mới!",
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w400,
          ),
          SizedBox(height: UISizes.height.h28),
          UIOutlinedButton(
            onPressed: _onAddAddressPressed,
            style: AppButtonStyle.primaryOutlineButtonStyle,
            isFullWidth: true,
            child: UIText(
              title: context.addNewAddress,
              titleColor: UIColors.primary,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
