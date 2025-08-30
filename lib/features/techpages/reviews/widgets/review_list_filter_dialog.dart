import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/textfields/ui_anchored_dropdown.dart';
import 'package:glasses/features/widgets/textfields/ui_dropdown_calendar_field.dart';
import 'package:glasses/features/techpages/reviews/bloc/technician_review_management_bloc.dart';

mixin ReviewFilterDelegate {
  void onApply({
    DateTime? date,
    int? star,
    ResponseStatus? status,
  });
}

enum ResponseStatus { responded, yetResponse }

extension ResponseStatusX on ResponseStatus {
  String get apiValue =>
      this == ResponseStatus.responded ? 'responded' : 'yetResponse';
  String localized(BuildContext ctx) => this == ResponseStatus.responded
      ? ctx.alreadyResponded
      : ctx.notYetResponded;
}

class ReviewListFilterDialog extends BaseDialog {
  final TechnicianReviewManagementBloc bloc; // truyền bloc từ màn hình
  late ReviewFilterDelegate? delegate;

  DateTime? _date;
  int? _star;
  ResponseStatus? _status;

  final GlobalKey _starFieldKey = GlobalKey();
  final GlobalKey _statusFieldKey = GlobalKey();

  ReviewListFilterDialog({
    required this.bloc,
    DateTime? date,
    int? star,
    ResponseStatus? status,
  }) {
    _date = date;
    _star = star;
    _status = status;
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            UIText(
              title: context.filter,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => context.router.popForced(),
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
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Column(
        children: [
          SizedBox(height: UISizes.height.h16),

          // --------- Chọn 1 ngày (controlled) ----------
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
                key: ValueKey('date_${_date?.toIso8601String() ?? 'null'}'),
                value: _date,
                disablePastDates: false,
                onChanged: (d) {
                  _date = d;
                },
              ),
            ],
          ),

          SizedBox(height: UISizes.height.h16),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.starCount,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
              StatefulBuilder(
                builder: (ctx, setState) => UISelectField(
                  key: ValueKey('star_${_star ?? 'null'}'),
                  value: _star?.toString(),
                  placeholder: context.all,
                  onPressed: () async {
                    final picked = await showUiAnchoredDropdown<int?>(
                      context: context,
                      anchorKey: _starFieldKey,
                      items: const [null, 5, 4, 3, 2, 1],
                      labelBuilder: (v) =>
                          v == null ? context.all : v.toString(),
                      isSelected: (v) => v == _star,
                    );
                    if (picked != null || _star != null) {
                      setState(() => _star = picked);
                    }
                  },
                ),
              ),
              SizedBox(
                key: _starFieldKey,
                height: 0,
                width: double.infinity,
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
              StatefulBuilder(
                builder: (ctx, setState) => UISelectField(
                  key: ValueKey('status_${_status?.apiValue ?? 'null'}'),
                  value: _status?.localized(context),
                  placeholder: context.all,
                  onPressed: () async {
                    final picked =
                        await showUiAnchoredDropdown<ResponseStatus?>(
                      context: context,
                      anchorKey: _statusFieldKey,
                      items: const [
                        null,
                        ResponseStatus.responded,
                        ResponseStatus.yetResponse
                      ],
                      labelBuilder: (v) =>
                          v == null ? context.all : v.localized(context),
                      isSelected: (v) => v == _status,
                    );
                    if (picked != null || _status != null) {
                      setState(() => _status = picked);
                    }
                  },
                ),
              ),
              SizedBox(
                key: _statusFieldKey,
                height: 0,
                width: double.infinity,
              ),
            ],
          ),

          SizedBox(height: UISizes.height.h16),

          Row(
            children: [
              Expanded(
                child: UIOutlinedButton(
                  style: AppButtonStyle.cancelOutlineButtonStyle,
                  onPressed: () => _clear(context),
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
                  onPressed: () => _apply(context),
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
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
    );
  }

  void _clear(BuildContext context) {
    final b = bloc;
    _date = null;
    _star = null;
    _status = null;

    context.router.popForced();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      b.add(ResetReviewFiltersEvent());
    });
  }

  void _apply(BuildContext context) {
    context.router.popForced();
    delegate?.onApply(date: _date, star: _star, status: _status);
  }
}
