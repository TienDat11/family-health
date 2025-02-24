import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/vouchers/vouchers.dart';
import 'package:glasses/shared/constants/constants.dart';

class SavingVoucherListPageView extends StatefulWidget {
  final VoucherListBloc bloc;

  const SavingVoucherListPageView({
    super.key,
    required this.bloc,
  });

  @override
  State<SavingVoucherListPageView> createState() =>
      _SavingVoucherListPageViewState();
}

class _SavingVoucherListPageViewState extends State<SavingVoucherListPageView> {
  // Scroll controller to detect end of the list
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final ScrollPosition position = _scrollController.position;
      if (position.pixels >= position.maxScrollExtent - Constants.kThreshold) {
        // widget.bloc.add(LoadMoreSinglePackageList());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(
            left: UISizes.width.w16,
            right: UISizes.width.w16,
            bottom: UISizes.height.h16,
          ),
          decoration: BoxDecoration(
            color: UIColors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title:context.enterDiscountCodeVoucher,
                titleColor: UIColors.primary,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: UISizes.height.h8),
              Row(
                children: [
                  const Expanded(child: UITextField()),
                  SizedBox(width: UISizes.width.w16),
                  UIOutlinedButton(
                    onPressed: () {},
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    isFullWidth: false,
                    child: UIText(
                      title: context.confirm,
                      titleColor: UIColors.primary,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: UIColors.white,
            ),
            child: const SavingVoucherListContent(),
          ),
        ),
      ],
    );
  }
}

class SavingVoucherListContent extends StatelessWidget {
  const SavingVoucherListContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<VoucherListBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: UISizes.height.h86,
            width: double.infinity,
            borderRadius: UISizes.square.r12,
          );
        },
        itemCount: 10,
      );
    }

    final entities = context.select<VoucherListBloc, List<VoucherEntity>>(
      (b) => b.state.entities,
    );

    return ListView.separated(
      padding: EdgeInsets.all(UISizes.square.r16),
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h12);
      },
      itemBuilder: (_, idx) {
        return VoucherItem.preorder(
          entity: entities.elementAt(idx),
        );
      },
      itemCount: entities.length,
    );
  }
}
