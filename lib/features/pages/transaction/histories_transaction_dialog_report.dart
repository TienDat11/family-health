import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:image_picker/image_picker.dart';

class HistoriesTransactionDialogReport extends BaseDialog {
  final List<String> reportIssues = [
    "Không nhận được tiền về tài khoản",
    "Vấn đề 1",
    "Vấn đề 2",
    "Vấn đề 3"
  ];
  late List<bool> selections = List.filled(reportIssues.length, false);

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: "Gửi phiếu hỗ trợ",
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    final TextEditingController _noteController = TextEditingController();

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
        maxWidth: 352.5,
      ),
      child: Container(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            int? selectedIndex;
            List<XFile> uploadedImages = [];
            String? errorText;

            Future<void> _pickReportImage() async {
              final fakePath =
                  '/path/to/mock/image_${uploadedImages.length + 1}.jpg';
              setState(() {
                uploadedImages.add(XFile(fakePath));
                errorText = null;
              });
            }

            void _validateAndSubmit() {
              if (selectedIndex == null) {
                setState(() {
                  errorText = "Vui lòng chọn lý do khiếu nại.";
                });
                return;
              }
              if (uploadedImages.isEmpty) {
                setState(() {
                  errorText = "Vui lòng tải lên ít nhất 1 hình ảnh.";
                });
                return;
              }
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  UIText(
                    title: context.reason,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primaryColor,
                  ),
                  SizedBox(height: UISizes.height.h16),

                  // Loại bỏ Scaffold, sử dụng ListView.separated trực tiếp
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reportIssues.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: UISizes.height.h16),
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          UICheckboxButton(
                            isSelected: selections[index],
                            onChanged: (newValue) {
                              setState(() {
                                selections[index] = newValue;
                              });
                            },
                          ),
                          SizedBox(width: UISizes.width.w8),
                          Expanded(
                            child: UIText(
                              title: reportIssues[index],
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  SizedBox(height: UISizes.height.h32),
                  UIText(
                    title: context.reasonDetail,
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h16),
                  UIText(
                    title: context.description,
                    titleColor: UIColors.title,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h8),
                  UITextArea(
                    controller: _noteController,
                    onChanged: (value) {},
                    validator: (value) {},
                  ),
                  SizedBox(height: UISizes.height.h16),
                  UIText(
                    title: context.issuesImage,
                    titleColor: UIColors.title,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h8),

                  // IMAGE GRID
                  Wrap(
                    spacing: UISizes.width.w16,
                    runSpacing: UISizes.height.h16,
                    children: [
                      ...uploadedImages.map((file) => Container(
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(UISizes.square.r12),
                            ),
                            height: UISizes.height.h100,
                            width: UISizes.width.w150,
                            child: Image.file(
                              File(file.path),
                              fit: BoxFit.cover,
                            ),
                          )),
                      if (uploadedImages.length < 9)
                        GestureDetector(
                          onTap: _pickReportImage,
                          child: SizedBox(
                            height: UISizes.height.h100,
                            width: UISizes.width.w150,
                            child: SvgPicture.asset(UISvgs.ktvCccd),
                          ),
                        ),
                    ],
                  ),

                  if (errorText != null)
                    Padding(
                      padding: EdgeInsets.only(top: UISizes.height.h16),
                      child: UIText(
                        title: errorText!,
                        titleColor: Colors.red,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  SizedBox(height: UISizes.height.h16),
                  UIFullFillButton(
                    onPressed: () {
                      _validateAndSubmit();
                      context.router.popForced(true);
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.splashGradientTop,
                    child: UIText(
                      title: "Gửi hỗ trợ",
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
