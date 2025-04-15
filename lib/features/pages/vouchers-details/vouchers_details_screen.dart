import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/vouchers-details/bloc/voucher_details_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class VouchersDetailsScreen extends StatefulWidget {
  final String id;

  const VouchersDetailsScreen({
    super.key,
    required this.id,
  });

  @override
  State<VouchersDetailsScreen> createState() => _VouchersDetailsScreenState();
}

class _VouchersDetailsScreenState extends State<VouchersDetailsScreen> {
  late VoucherDetailsBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<VoucherDetailsBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialVoucherDetailEvent(id: widget.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Chi tiết mã giảm giá"),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(UISizes.square.r20),
            padding: EdgeInsets.all(UISizes.square.r20),
            decoration: BoxDecoration(
              color: UIColors.green100,
              borderRadius: BorderRadius.circular(UISizes.square.r10),
              border: Border.all(color: UIColors.green700),
            ),
            child: Column(
              children: [
                BlocSelector<VoucherDetailsBloc, VoucherDetailsState,
                    UserVoucherEntity?>(
                  selector: (state) => state.entity,
                  builder: (_, entity) {
                    if (entity == null) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return UIText(
                      title:
                          entity.voucher.name.capitalize() ?? Constants.kEmpty,
                      titleSize: UISizes.font.sp22,
                      fontWeight: FontWeight.w700,
                      titleColor: UIColors.green700,
                    );
                  },
                ),
                SizedBox(height: UISizes.width.w12),
                BlocSelector<VoucherDetailsBloc, VoucherDetailsState,
                    UserVoucherEntity?>(
                  selector: (state) => state.entity,
                  builder: (_, entity) {
                    if (entity == null) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return UIText(
                      title: entity.voucher.description,
                      titleSize: UISizes.font.sp15,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                      textAlign: TextAlign.center,
                    );
                  },
                ),
                SizedBox(height: UISizes.width.w10),
                UIText(
                  title:
                      "Lưu ý:  Khi bạn áp dụng mã khuyến mãi sẽ không nhận được con số để quay dự thưởng",
                  titleSize: UISizes.font.sp15,
                  fontWeight: FontWeight.w600,
                  titleColor: UIColors.red400,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: UISizes.width.w12),
                UIText(
                  title: "Mã code",
                  titleSize: UISizes.font.sp15,
                  fontWeight: FontWeight.w600,
                  titleColor: UIColors.text,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: UISizes.width.w12),
                BlocSelector<VoucherDetailsBloc, VoucherDetailsState,
                    UserVoucherEntity?>(
                  selector: (state) => state.entity,
                  builder: (_, entity) {
                    if (entity == null) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return UIText(
                      title: entity.voucher.code, // Hiển thị tên voucher
                      titleSize: UISizes.font.sp22,
                      fontWeight: FontWeight.w700,
                      titleColor: UIColors.green700,
                    );
                  },
                ),
                SizedBox(height: UISizes.width.w14),
                BlocSelector<VoucherDetailsBloc, VoucherDetailsState,
                    UserVoucherEntity?>(
                  selector: (state) => state.entity,
                  builder: (_, entity) => UIFullFillButton(
                    onPressed: () async {
                      if (entity == null || entity.voucher.code.isEmpty) {
                        return;
                      }
                      Clipboard.setData(ClipboardData(
                        text: entity.voucher.code,
                      )).then((_) {
                        ToastUtils.show(
                          context,
                          title: context.copySuccessful,
                          message:
                              "Mã code (${entity.voucher.code}) đã được sao chép!",
                          bgColor: UIColors.green300,
                          prColor: UIColors.green500,
                        );
                      });
                    },
                    isFullWidth: true, // Bật toàn chiều rộng
                    isEnabled: entity != null && entity.voucher.code.isNotEmpty,
                    backgroundColor: UIColors.green600,
                    child: UIText(
                      title: "Sao chép mã",
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
