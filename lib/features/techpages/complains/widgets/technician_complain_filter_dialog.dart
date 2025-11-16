import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/textfields/ui_anchored_dropdown.dart';
import 'package:glasses/features/widgets/textfields/ui_dropdown_calendar_field.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

enum ResponseStatus { responded, yetResponse }

extension ResponseStatusX on ResponseStatus {
  String get apiValue =>
      this == ResponseStatus.responded ? 'responded' : 'yetResponse';
  String localized(BuildContext ctx) => this == ResponseStatus.responded
      ? ctx.alreadyResponded
      : ctx.notYetResponded;
}

class TechnicianComplainFilterDialog extends BaseDialog {
  final DateTime? initialDateRequest;
  final String? initialResponseStatus;
  final Function(DateTime?, String?) onApply;

  TechnicianComplainFilterDialog({
    required this.initialDateRequest,
    required this.initialResponseStatus,
    required this.onApply,
  });

  final GlobalKey _statusFieldKey = GlobalKey();
  DateTime? _dateRequest;
  ResponseStatus? _responseStatus;

  @override
  void initialize({required BuildContext context}) {
    super.initialize(context: context);
    _dateRequest = initialDateRequest;
    _responseStatus = initialResponseStatus != null
        ? (initialResponseStatus == 'responded'
            ? ResponseStatus.responded
            : ResponseStatus.yetResponse)
        : null;
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.filter,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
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
    return StatefulBuilder(
      builder: (context, setState) => Padding(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Column(
          children: [
            SizedBox(height: UISizes.height.h16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.time,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  titleColor: UIColors.title,
                ),
                SizedBox(height: UISizes.height.h8),
                UiDropdownCalendarField(
                  value: _dateRequest,
                  disablePastDates: false,
                  onChanged: (date) {
                    _dateRequest = date;
                  },
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.responseStatus,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  titleColor: UIColors.title,
                ),
                SizedBox(height: UISizes.height.h8),
                UISelectField(
                  value: _responseStatus?.localized(context),
                  placeholder: 'Chọn trạng thái',
                  onPressed: () async {
                    final picked =
                        await showUiAnchoredDropdown<ResponseStatus?>(
                      context: contextParent,
                      anchorKey: _statusFieldKey,
                      items: [
                        null,
                        ResponseStatus.responded,
                        ResponseStatus.yetResponse
                      ],
                      labelBuilder: (v) =>
                          v == null ? 'Tất cả' : v!.localized(context),
                      isSelected: (v) => v == _responseStatus,
                    );
                    if (picked != null || _responseStatus != null) {
                      setState(() => _responseStatus = picked);
                    }
                  },
                ),
                SizedBox(
                  key: _statusFieldKey,
                  height: 0,
                  width: double.infinity,
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h24),
            Row(
              children: [
                Expanded(
                  child: UIOutlinedButton(
                    onPressed: () => _clearFilters(setState),
                    style: AppButtonStyle.cancelOutlineButtonStyle,
                    child: UIText(
                      title: context.clearAllFilter,
                      titleColor: UIColors.red500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Expanded(
                  child: UIFullFillButton(
                    backgroundColor: UIColors.primaryColor,
                    onPressed: _applyFilters,
                    child: UIText(
                      title: context.apply,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _clearFilters(StateSetter setState) {
    setState(() {
      _dateRequest = null;
      _responseStatus = null;
    });
    onApply(null, null);
  }

  void _applyFilters() {
    LogUtils.d('[TechnicianComplainFilterDialog] Applying filters: dateRequest=${_dateRequest}, responseStatus=${_responseStatus?.apiValue}');
    onApply(_dateRequest, _responseStatus?.apiValue);
    Navigator.of(contextParent).pop();
  }
}
