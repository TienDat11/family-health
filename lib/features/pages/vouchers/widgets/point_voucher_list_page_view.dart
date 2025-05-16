import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/change_point_dialog.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/vouchers/vouchers.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

class PointVoucherListPageView extends StatefulWidget {
  final VoucherListBloc bloc;

  const PointVoucherListPageView({
    super.key,
    required this.bloc,
  });

  @override
  State<PointVoucherListPageView> createState() =>
      _PointVoucherListPageViewState();
}

class _PointVoucherListPageViewState extends State<PointVoucherListPageView> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VoucherListBloc, VoucherListState>(
      listenWhen: (previous, current) =>
          previous.redeemSuccess != current.redeemSuccess ||
          previous.redeemError != current.redeemError,
      listener: (context, state) {
        if (state.redeemSuccess) {
          // ScaffoldMessenger.of(context).showSnackBar(
          //   const SnackBar(content: Text("Đổi điểm thành công!")),
          // );
          ToastUtils.show(
            context,
            title: context.success,
            message: "Đổi điểm thành công!",
            bgColor: UIColors.green300,
            prColor: UIColors.green500,
          );

          context.read<VoucherListBloc>().add(ResetRedeemStatusEvent());
        } else if (state.redeemError != null) {
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text(state.redeemError!)),
          // );
          // context.read<VoucherListBloc>().add(ResetRedeemStatusEvent());
          ToastUtils.show(
            context,
            message: "Đổi điểm thất bại!",
          );
        }
      },
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final isInitialLoading = context.select<VoucherListBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
        itemBuilder: (_, idx) => LoadingSkeleton(
          height: UISizes.height.h196,
          width: double.infinity,
          borderRadius: UISizes.square.r16,
        ),
        itemCount: 10,
      );
    }

    return Column(
      children: [
        _buildHeader(context),
        SizedBox(height: UISizes.height.h18),
        const Expanded(
          child: PointVoucherListContentChangePoint(),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: UISizes.width.w16,
        right: UISizes.width.w16,
        bottom: UISizes.height.h16,
      ),
      color: UIColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.enterDiscountCodeVoucher,
            titleColor: UIColors.primary,
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              Expanded(child: UITextField(controller: _controller)),
              SizedBox(width: UISizes.width.w16),
              UIOutlinedButton(
                onPressed: () {
                  widget.bloc.add(SearchPointVoucherListEvent(
                    search: _controller.text,
                  ));
                },
                style: AppButtonStyle.primaryOutlineButtonStyle,
                isFullWidth: false,
                child: UIText(
                  title: context.confirm,
                  titleColor: UIColors.primary,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h18),
          Row(
            children: [
              UIText(
                title: "Điểm hiện tại:",
                titleColor: UIColors.text,
                titleSize: UISizes.font.sp17,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(width: UISizes.width.w8),
              BlocSelector<VoucherListBloc, VoucherListState,
                  AccumulateEntity?>(
                selector: (state) => state.accumulate,
                builder: (_, accumulate) => UIText(
                  title: (accumulate?.currentPoint ?? 0).toString(),
                  titleColor: UIColors.orange400,
                  fontWeight: FontWeight.w700,
                  titleSize: UISizes.font.sp18,
                ),
              ),
              SizedBox(width: UISizes.width.w2),
              Padding(
                padding: EdgeInsets.only(bottom: UISizes.height.h4),
                child: SvgPicture.asset(
                  UISvgs.icGroup,
                  height: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PointVoucherListContentChangePoint extends StatelessWidget {
  const PointVoucherListContentChangePoint({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<VoucherListBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return Column(
        children: [
          SizedBox(height: UISizes.height.h16),
          ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
            itemBuilder: (_, idx) => LoadingSkeleton(
              height: UISizes.height.h86,
              width: double.infinity,
              borderRadius: UISizes.square.r12,
            ),
            itemCount: 10,
          ),
        ],
      );
    }

    final entities = context.select<VoucherListBloc, List<VoucherEntity>>(
      (b) => b.state.voucherEntity,
    );

    final voucherDetailsList =
        context.select<VoucherListBloc, List<VoucherDetailsEntity>>(
      (b) => b.state.voucherDetailsList,
    );

    final String userId = context.select<VoucherListBloc, String>(
      (b) => b.state.userId ?? '',
    );

    final currentPoint =
        context.read<VoucherListBloc>().state.accumulate?.currentPoint ?? 0;

    return SingleChildScrollView(
      child: Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(UISizes.square.r16),
            separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
            itemCount: entities.length,
            itemBuilder: (_, idx) {
              final voucherEntity = entities[idx];
              return VoucherChoosenItem.exchangeVouchers(
                voucherEntity: voucherEntity,
                onChoose: () {
                  final bloc = context.read<VoucherListBloc>();
                  final voucherDetails = voucherDetailsList[idx];
                  showDialog(
                    context: context,
                    builder: (_) => ChangePointDialog(
                      point: voucherEntity.point,
                      voucherUserId: voucherDetails,
                      voucherEntity: voucherEntity,
                      userId: userId,
                      bloc: bloc,
                    ),
                  );
                },
              );
            },
          ),
          _buildGuideline(context),
        ],
      ),
    );
  }

  Widget _buildGuideline(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      padding: EdgeInsets.all(UISizes.square.r16),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGuideItem("Hướng dẫn sử dụng mã giảm giá"),
          SizedBox(height: UISizes.height.h12),
          _buildGuideItem("Cách đổi mã giảm giá"),
          SizedBox(height: UISizes.height.h12),
          _buildGuideItem("Cách kiếm điểm để đổi mã giảm giá"),
        ],
      ),
    );
  }

  Widget _buildGuideItem(String title) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w16,
        vertical: UISizes.height.h12,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UISizes.square.r12),
        border: Border.all(color: UIColors.primary),
      ),
      child: Row(
        children: [
          Expanded(
            child: UIText(
              title: title,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w500,
              titleColor: UIColors.text,
              lineHeight: 1.0,
            ),
          ),
          RotatedBox(
            quarterTurns: 3,
            child: SvgPicture.asset(
              UISvgs.arrowLeftSvg,
              colorFilter: ColorFilter.mode(
                UIColors.text,
                BlendMode.srcIn,
              ),
              width: UISizes.width.w24,
            ),
          ),
        ],
      ),
    );
  }
}
