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
  final String orderId;
  const ComplainScreen({
    super.key,
    required this.orderId,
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
      _bloc.add(InitialComplainEvent(orderId: widget.orderId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Khiếu nại",
      ),
      body: SingleChildScrollView(
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Container(
              padding: EdgeInsets.all(UISizes.square.r16),
              decoration: BoxDecoration(
                color: UIColors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: context.qualityOfService,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primary,
                  ),
                  BlocSelector<ComplainBloc, ComplainState,
                      QualityOfServiceComplainType?>(
                    builder: (context, selectedType) {
                      return ListView.separated(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (_, idx) {
                          final type = QualityOfServiceComplainType.values[idx];
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: UISizes.height.h16,
                            ),
                            child: Row(
                              children: [
                                UICheckboxButton(
                                  isSelected: type == selectedType,
                                  color: UIColors.primary,
                                  onChanged: (bool newVal) {
                                    if (newVal) {
                                      _bloc.add(OnChangedComplainTypeEvent(
                                        type: type,
                                      ));
                                    }
                                  },
                                ),
                                SizedBox(width: UISizes.square.r8),
                                UIText(
                                  title: type.localized(context),
                                  titleColor: UIColors.text,
                                  fontWeight: FontWeight.w500,
                                  titleSize: UISizes.font.sp14,
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (_, __) {
                          return Divider(
                            color: UIColors.enableBorder,
                            height: UISizes.height.h1,
                          );
                        },
                        itemCount: QualityOfServiceComplainType.values.length,
                      );
                    },
                    selector: (state) => state.type,
                  ),
                ],
              ),
            ),
            Container(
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
                  BlocSelector<ComplainBloc, ComplainState, List<XFile>>(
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
                            return Container(
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  UISizes.square.r8,
                                ),
                              ),
                              child: Image.file(
                                File(xFile.path),
                                fit: BoxFit.cover,
                              ),
                            );
                          }
                          return GestureDetector(
                            onTap: _pickAvatar,
                            child: SvgPicture.asset(
                              UISvgs.ktvBodyImage,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            Container(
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
                  title: "Gửi đánh giá",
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

  Future<void> onSendComplain() async {
    final QualityOfServiceComplainType? reason = _bloc.state.type;
    final String? complain = _bloc.state.complain;

    if (reason == null || complain == null) {
      ToastUtils.show(
        context,
        message: "Vui lòng nhập nội dung khiếu nại và chi tiết vấn đề!",
      );
      return;
    }

    _bloc.add(OnSubmitComplainEvent(
      orderId: widget.orderId,
      reason: reason.localized(context),
      description: complain,
      onFailure: () {
        context.router.popForced(false);
        ToastUtils.show(
          context,
          message:
              "Có lỗi xảy ra trong quá trình gửi khiếu nại. Vui lòng thử lại!",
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

  // ComplainSuccessDialog()
  // ..initialize(context: context)
  // ..show();
  //
  Future<void> _pickAvatar() async {
    final ImagePicker picker = ImagePicker();
    final response = await picker.pickMultiImage(limit: 3);
    if (response.isEmpty) {
      return;
    }
    final List<XFile> issueImages = response;
    _bloc.add(OnSelectIssueImageEvent(issueImages: issueImages));
  }
}
