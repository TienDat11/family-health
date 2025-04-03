import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/textfields/ui_date_range_field.dart';

mixin HistoryTransactionListFilterDelegate {}

class HistoryTransactionListFilterDialog extends BaseDialog {
  final HistoryTransactionListFilterDelegate? delegate;
  final GlobalKey<UiDateRangeFieldState> _datePickerKey = GlobalKey();
  DateTime? _startDate;
  DateTime? _endDate;

  final List<TransactionTab> _transactionTabs =
      TransactionTab.values.sublist(1);
  final Set<TransactionTab> _selectedTransactionTypes = {};

  final List<StatusTransactionHistoryType> _statusTypes =
      StatusTransactionHistoryType.values;
  final Set<StatusTransactionHistoryType> _selectedStatusTypes = {};

  HistoryTransactionListFilterDialog({
    Key? key,
    this.delegate,
  });

  void initializeFilters() {
    _selectedTransactionTypes.addAll(_transactionTabs);
    _selectedStatusTypes.addAll(_statusTypes);
  }

  @override
  Widget headerBuilder(BuildContext context) {
    if (_selectedTransactionTypes.isEmpty && _selectedStatusTypes.isEmpty) {
      initializeFilters();
    }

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
    return Column(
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
            UiDateRangeField(
              key: _datePickerKey,
              initialStartDate: _startDate,
              initialEndDate: _endDate,
              onDateRangeSelected: (start, end) {
                _startDate = start;
                _endDate = end;
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.tradingType,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              titleColor: UIColors.title,
            ),
            SizedBox(height: UISizes.height.h8),
            StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  mainAxisExtent: UISizes.height.h24,
                ),
                itemCount: _transactionTabs.length,
                itemBuilder: (context, index) {
                  final tab = _transactionTabs[index];
                  final isSelected = _selectedTransactionTypes.contains(tab);

                  return Row(
                    children: [
                      UICheckboxButton(
                        isSelected: isSelected,
                        onChanged: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedTransactionTypes.add(tab);
                            } else {
                              _selectedTransactionTypes.remove(tab);
                            }
                          });
                        },
                      ),
                      SizedBox(width: UISizes.width.w8),
                      Expanded(
                        child: UIText(
                          title: tab.localized(context),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  );
                },
              );
            }),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.status,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              titleColor: UIColors.title,
            ),
            SizedBox(height: UISizes.height.h8),
            StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  mainAxisExtent: UISizes.height.h24,
                ),
                itemCount: _statusTypes.length,
                itemBuilder: (context, index) {
                  final status = _statusTypes[index];
                  final isSelected = _selectedStatusTypes.contains(status);

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UICheckboxButton(
                        isSelected: isSelected,
                        onChanged: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedStatusTypes.add(status);
                            } else {
                              _selectedStatusTypes.remove(status);
                            }
                          });
                        },
                      ),
                      SizedBox(width: UISizes.width.w8),
                      Expanded(
                        child: UIText(
                          title: status.localized(context),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  );
                },
              );
            }),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Row(
          children: [
            Expanded(
              child: UIOutlinedButton(
                onPressed: () => _clearAllFilters(context),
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
                onPressed: () => _applyFilters(context),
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
    );
  }

  void _clearAllFilters(BuildContext context) {
    _datePickerKey.currentState?.clearDates();
    _startDate = null;
    _endDate = null;
    _selectedTransactionTypes.clear();
    _selectedStatusTypes.clear();

    context.router.popForced();
    show();
  }

  void _applyFilters(BuildContext context) {
    final filterResults = {
      'startDate': _startDate,
      'endDate': _endDate,
      'transactionTypes': _selectedTransactionTypes.toList(),
      'statusTypes': _selectedStatusTypes.toList(),
    };

    context.router.popForced(filterResults);
  }

  @override
  Dialog build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      child: Container(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerBuilder(context),
            Flexible(
              child: SingleChildScrollView(
                child: contentBuilder(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
