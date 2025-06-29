import 'dart:io';
import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/complain/bloc/complain_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class ComplainScreen extends StatefulWidget {
  final String? orderId;
  final String? transactionid;
  
  const ComplainScreen({
    super.key,
    this.orderId,
    this.transactionid,
  });

  @override
  State<ComplainScreen> createState() => _ComplainScreenState();
}

class _ComplainScreenState extends State<ComplainScreen> {
  late ComplainBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ComplainBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialComplainEvent(
        orderId: widget.orderId,
        transactionId: widget.transactionid,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: _bloc.state.isTransactionComplain 
            ? "Khiếu nại giao dịch" 
            : "Khiếu nại đơn hàng",
      ),
      body: SingleChildScrollView(
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            _buildIssueTypeSection(),
            _buildComplainTypeSection(),
            _buildDetailSection(),
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildIssueTypeSection() {
    return BlocSelector<ComplainBloc, ComplainState, bool>(
      selector: (state) => state.isTransactionComplain,
      builder: (context, isTransactionComplain) {
        if (isTransactionComplain) return const SizedBox.shrink();
        
        return Container(
          padding: EdgeInsets.all(UISizes.square.r16),
          decoration: BoxDecoration(
            color: UIColors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.reason,
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.primary,
              ),
              SizedBox(height: UISizes.height.h16),
              BlocSelector<ComplainBloc, ComplainState, ComplainIssueType?>(
                selector: (state) => state.issueType,
                builder: (context, selectedIssueType) {
                  return ListView.separated(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (_, idx) {
                      final issueType = ComplainIssueType.values[idx];
                      return _buildSelectionItem(
                        isSelected: issueType == selectedIssueType,
                        title: issueType.localized(context),
                        onChanged: (bool newVal) {
                          if (newVal) {
                            _bloc.add(OnChangedIssueTypeEvent(issueType: issueType));
                          }
                        },
                      );
                    },
                    separatorBuilder: (_, __) => _buildDivider(),
                    itemCount: ComplainIssueType.values.length,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildComplainTypeSection() {
    return BlocSelector<ComplainBloc, ComplainState, bool>(
      selector: (state) => state.isTransactionComplain,
      builder: (context, isTransactionComplain) {
        return Container(
          padding: EdgeInsets.all(UISizes.square.r16),
          decoration: BoxDecoration(
            color: UIColors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: isTransactionComplain 
                    ? "Loại vấn đề giao dịch"
                    : context.qualityOfService,
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.primary,
              ),
              SizedBox(height: UISizes.height.h16),
              if (isTransactionComplain)
                _buildTransactionComplainTypes()
              else
                _buildOrderComplainTypes(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTransactionComplainTypes() {
    return BlocSelector<ComplainBloc, ComplainState, TransactionComplainType?>(
      selector: (state) => state.transactionComplainType,
      builder: (context, selectedType) {
        return ListView.separated(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, idx) {
            final type = TransactionComplainType.values[idx];
            return _buildSelectionItem(
              isSelected: type == selectedType,
              title: type.localized(context),
              onChanged: (bool newVal) {
                if (newVal) {
                  _bloc.add(OnChangedTransactionComplainTypeEvent(type: type));
                }
              },
            );
          },
          separatorBuilder: (_, __) => _buildDivider(),
          itemCount: TransactionComplainType.values.length,
        );
      },
    );
  }

  Widget _buildOrderComplainTypes() {
    return BlocSelector<ComplainBloc, ComplainState, QualityOfServiceComplainType?>(
      selector: (state) => state.orderComplainType,
      builder: (context, selectedType) {
        return ListView.separated(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, idx) {
            final type = QualityOfServiceComplainType.values[idx];
            return _buildSelectionItem(
              isSelected: type == selectedType,
              title: type.localized(context),
              onChanged: (bool newVal) {
                if (newVal) {
                  _bloc.add(OnChangedOrderComplainTypeEvent(type: type));
                }
              },
            );
          },
          separatorBuilder: (_, __) => _buildDivider(),
          itemCount: QualityOfServiceComplainType.values.length,
        );
      },
    );
  }

  Widget _buildSelectionItem({
    required bool isSelected,
    required String title,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
      child: Row(
        children: [
          UICheckboxButton(
            isSelected: isSelected,
            color: UIColors.primary,
            onChanged: onChanged,
          ),
          SizedBox(width: UISizes.square.r8),
          Expanded(
            child: UIText(
              title: title,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: UIColors.enableBorder,
      height: UISizes.height.h1,
    );
  }

  Widget _buildDetailSection() {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.detailOfIssues,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primary,
          ),
          SizedBox(height: UISizes.height.h8),
          UITextArea(
            onChanged: (newValue) {
              _bloc.add(OnChangedComplainEvent(complain: newValue));
            },
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: context.issuesImage,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.title,
          ),
          SizedBox(height: UISizes.height.h8),
          _buildImageGrid(),
        ],
      ),
    );
  }

  Widget _buildImageGrid() {
    return BlocSelector<ComplainBloc, ComplainState, List<XFile>>(
      selector: (state) => state.issueImages,
      builder: (_, issueImages) {
        return GridView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: UISizes.height.h16,
            crossAxisSpacing: UISizes.width.w12,
          ),
          itemCount: 3,
          itemBuilder: (context, idx) {
            if (idx < issueImages.length) {
              final xFile = issueImages.elementAt(idx);
              return _buildImageItem(xFile);
            }
            return _buildAddImageButton();
          },
        );
      },
    );
  }

  Widget _buildImageItem(XFile xFile) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UISizes.square.r8),
      ),
      child: Stack(
        children: [
          Image.file(
            File(xFile.path),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () => _removeImage(xFile),
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: UIColors.red500,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close,
                  color: UIColors.white,
                  size: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddImageButton() {
    return GestureDetector(
      onTap: _pickImages,
      child: Container(
        decoration: BoxDecoration(
          color: UIColors.gray100,
          borderRadius: BorderRadius.circular(UISizes.square.r8),
          border: Border.all(color: UIColors.enableBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_photo_alternate_outlined,
              color: UIColors.gray500,
              size: 24,
            ),
            SizedBox(height: UISizes.height.h4),
            UIText(
              title: "Thêm ảnh",
              titleSize: UISizes.font.sp12,
              titleColor: UIColors.gray500,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      padding: EdgeInsets.only(
        left: UISizes.square.r16,
        right: UISizes.square.r16,
        top: UISizes.square.r16,
        bottom: max(
          MediaQuery.of(context).padding.bottom,
          UISizes.square.r16,
        ),
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: UIFullFillButton(
        onPressed: onSendComplain,
        isFullWidth: true,
        backgroundColor: UIColors.primary,
        child: UIText(
          title: "Gửi khiếu nại",
          titleColor: UIColors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Future<void> onSendComplain() async {
    final state = _bloc.state;
    final isTransactionComplain = state.isTransactionComplain;
    
    // Validate based on complain type
    if (isTransactionComplain) {
      if (state.transactionComplainType == null || state.complain == null) {
        ToastUtils.show(
          context,
          message: "Vui lòng chọn loại vấn đề và nhập chi tiết khiếu nại!",
        );
        return;
      }
    } else {
      if (state.issueType == null || state.orderComplainType == null || state.complain == null) {
        ToastUtils.show(
          context,
          message: "Vui lòng chọn đầy đủ thông tin và nhập chi tiết khiếu nại!",
        );
        return;
      }
    }

    final reason = isTransactionComplain 
        ? state.transactionComplainType!.localized(context)
        : state.orderComplainType!.localized(context);
    
    final issue = isTransactionComplain
        ? "Vấn đề giao dịch"
        : state.issueType!.localized(context);

    _bloc.add(OnSubmitComplainEvent(
      orderId: state.orderId,
      transactionId: state.transactionId,
      reason: reason,
      description: state.complain!,
      issue: issue,
      onFailure: () {
        context.router.popForced(false);
        ToastUtils.show(
          context,
          message: "Có lỗi xảy ra trong quá trình gửi khiếu nại. Vui lòng thử lại!",
        );
      },
      onSuccess: () {
        context.router.popForced(true);
        ToastUtils.show(
          context,
          title: "Khiếu nại thành công",
          message: "Đơn khiếu nại đã được gửi. Vui lòng chờ phản hồi!",
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
      },
    ));
  }

  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final response = await picker.pickMultiImage(limit: 3);
    if (response.isEmpty) return;
    
    final List<XFile> issueImages = response;
    _bloc.add(OnSelectIssueImageEvent(issueImages: issueImages));
  }

  void _removeImage(XFile imageToRemove) {
    final currentImages = List<XFile>.from(_bloc.state.issueImages);
    currentImages.removeWhere((image) => image.path == imageToRemove.path);
    _bloc.add(OnSelectIssueImageEvent(issueImages: currentImages));
  }
}
