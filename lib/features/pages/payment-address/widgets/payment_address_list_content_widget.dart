import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment-address/bloc/payment_address_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/address/payment_address_item.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class PaymentAddressListContentWidget extends StatelessWidget {
  const PaymentAddressListContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<PaymentAddressBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: UISizes.height.h140,
            width: double.maxFinite,
            borderRadius: UISizes.square.r16,
          );
        },
        separatorBuilder: (_, __) {
          return Divider(
            color: UIColors.enableBorder,
            height: UISizes.height.h1,
          );
        },
        itemCount: 10,
      );
    }

    final entities = context.select<PaymentAddressBloc, List<AddressEntity>>(
      (b) => b.state.entities,
    );

    final addressSelected = context.select<PaymentAddressBloc, AddressEntity?>(
      (b) => b.state.selected,
    );

    if (entities.isNotEmpty) {
      return ListView.separated(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (_, idx) {
          final AddressEntity entity = entities.elementAt(idx);
          return PaymentAddressItem(
            isDefault: entity.isDefault,
            editable: true,
            isSelected: addressSelected?.id == entity.id,
            entity: entity,
            onRadioChanged: (entity) {
              context
                  .read<PaymentAddressBloc>()
                  .add(SelectPaymentAddressEvent(entity: entity));
            },
            onEditPressed: () {
              context.router
                  .push(ProfileEditAddressRoute(id: entity.id))
                  .then((result) {
                if (result == true) {
                  context
                      .read<PaymentAddressBloc>()
                      .add(InitializePaymentAddressEvent());
                }
              });
            },
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(
            height: UISizes.height.h16,
          );
        },
        itemCount: entities.length,
      );
    }

    return Container(
      color: UIColors.white,
      padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
      alignment: Alignment.center,
      child: UIText(
        title: context.sorryNoMatchingDataAvailable,
        titleColor: UIColors.text,
        titleSize: UISizes.font.sp14,
      ),
    );
  }
}
