part of 'dialogs.dart';

mixin AccumulateListFilterDelegate {
  void onFilterConfirm(DateTime? datetime, String? status);
}

class AccumulateListFilterDateController extends ValueNotifier<DateTime?> {
  AccumulateListFilterDateController() : super(null);
}

class AccumulateListFilterStatusController extends ValueNotifier<String?> {
  AccumulateListFilterStatusController() : super(null);

  // void addList(List<String> entities) {
  //   value.addAll(entities);
  //   notifyListeners();
  // }
  //
  // void add(String entity) {
  //   value.add(entity);
  //   notifyListeners();
  // }
  //
  // void remove(String entity) {
  //   value.removeWhere((e) => e == entity);
  //   notifyListeners();
  // }
  //
  // void removeAll() {
  //   value = List.empty();
  //   notifyListeners();
  // }
  //
  // List<String> get entities => List.from(value);
}

class AccumulateListFilterDialog extends BaseDialog {
  AccumulateListFilterDelegate? delegate;
  late AccumulateListFilterDateController dateController;
  late AccumulateListFilterStatusController statusController;

  AccumulateListFilterDialog({DateTime? datetime, String? status}) {
    dateController = AccumulateListFilterDateController();
    dateController.value = datetime;
    statusController = AccumulateListFilterStatusController();
    statusController.value = status;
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
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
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
              ValueListenableBuilder<DateTime?>(
                valueListenable: dateController,
                builder: (context, value, child) {
                  return UICalendarField(
                    selectedDate: dateController.value,
                    startDate: DateTime.now(),
                    onChanged: (datetime) {
                      dateController.value = datetime;
                    },
                  );
                },
              ),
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
              ValueListenableBuilder<String?>(
                valueListenable: statusController,
                builder: (context, value, child) {
                  return Row(
                    children: [
                      Row(
                        children: [
                          UICheckboxButton(
                            isSelected: statusController.value == "hoanThanh",
                            onChanged: (bool newVal) {
                              if (newVal) {
                                statusController.value = "hoanThanh";
                              } else {
                                statusController.value = null;
                              }
                            },
                          ),
                          SizedBox(width: UISizes.width.w4),
                          UIText(title: context.completed),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          UICheckboxButton(
                            isSelected: statusController.value == "dangXuly",
                            onChanged: (bool newVal) {
                              if (newVal) {
                                statusController.value = "dangXuly";
                              } else {
                                statusController.value = null;
                              }
                            },
                          ),
                          SizedBox(width: UISizes.width.w4),
                          UIText(title: context.processing),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          UICheckboxButton(
                            isSelected: statusController.value == "thatBai",
                            onChanged: (bool newVal) {
                              if (newVal) {
                                statusController.value = "thatBai";
                              } else {
                                statusController.value = null;
                              }
                            },
                          ),
                          SizedBox(width: UISizes.width.w4),
                          UIText(title: context.failed),
                        ],
                      ),
                    ],
                  );
                },
              )
            ],
          ),
          SizedBox(height: UISizes.height.h32),
          Row(
            children: [
              Expanded(
                child: UIOutlinedButton(
                  onPressed: () {
                    statusController.value = null;
                    dateController.value = null;
                  },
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
                  onPressed: () {
                    delegate?.onFilterConfirm(
                      dateController.value,
                      statusController.value,
                    );
                    context.router.popForced(true);
                  },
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
          )
        ],
      ),
    );
  }

  // @override
  // Dialog build(BuildContext context) {
  //   return Dialog(
  //     backgroundColor: UIColors.white,
  //     insetAnimationDuration: const Duration(milliseconds: 180),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(UISizes.square.r16),
  //     ),
  //     insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
  //     child: Padding(
  //       padding: EdgeInsets.all(UISizes.square.r16),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           UIText(
  //             title: context.filter,
  //             titleSize: UISizes.font.sp18,
  //             fontWeight: FontWeight.w700,
  //             titleColor: UIColors.dialogTitle,
  //           ),
  //           SizedBox(height: UISizes.height.h16),
  //           UIText(
  //             title: context.time,
  //             titleColor: UIColors.title,
  //             titleSize: UISizes.font.sp14,
  //             fontWeight: FontWeight.w400,
  //           ),
  //           SizedBox(height: UISizes.height.h16),
  //           UIText(
  //             title: context.status,
  //             titleColor: UIColors.title,
  //             titleSize: UISizes.font.sp14,
  //             fontWeight: FontWeight.w400,
  //           ),
  //           UIText(
  //             title: context.staff,
  //             titleColor: UIColors.title,
  //             titleSize: UISizes.font.sp14,
  //             fontWeight: FontWeight.w400,
  //           ),
  //           SizedBox(height: UISizes.height.h32),
  //           Row(
  //             children: [
  //               Flexible(
  //                 child: UIOutlinedButton(
  //                   onPressed: () {
  //                     // delegate?.onDialogConfirmPressed();
  //                     context.router.popForced();
  //                   },
  //                   style: AppButtonStyle.cancelOutlineButtonStyle,
  //                   isFullWidth: true,
  //                   child: UIText(
  //                     title: context.clearAllFilter,
  //                     titleColor: UIColors.red500,
  //                     titleSize: UISizes.font.sp12,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //               ),
  //               SizedBox(width: UISizes.width.w16),
  //               Flexible(
  //                 child: UIFullFillButton(
  //                   onPressed: () {
  //                     // delegate?.onDialogConfirmPressed();
  //                     context.router.popForced();
  //                   },
  //                   isFullWidth: true,
  //                   backgroundColor: UIColors.primary,
  //                   child: UIText(
  //                     title: context.apply,
  //                     titleColor: UIColors.white,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }
}
