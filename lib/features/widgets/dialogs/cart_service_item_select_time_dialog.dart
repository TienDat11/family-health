part of 'dialogs.dart';

mixin CartServiceItemTimeDialogDelegate {
  void onTimeDialogConfirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  });
}

class CartServiceItemSelectTimeDialog extends BaseDialog {
  late CartServiceItemEditBloc _bloc;
  CartServiceItemTimeDialogDelegate? delegate;

  CartServiceItemSelectTimeDialog({
    required this.cartEntity,
    required this.entity,
  }) {
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
    Map<String, int>? numOfOptions = {};
    Map<String, bool> multiTimesOfOptions = {};

    List<CartItemOptionEntity> options = [];

    for (var opt in entity.selectedOptions) {
      opt = opt.clone();
      numOfOptions[opt.id] = opt.numOfOption;
      final idx = options.indexWhere((e) => e.id == opt.id);
      if (idx != -1) {
        options[idx].numOfOption += 1;
        multiTimesOfOptions[opt.id] = false;
      } else {
        opt.numOfOption = opt.numOfOption;
        options.add(opt);
        multiTimesOfOptions[opt.id] = true;
      }
    }
    Map<String, Map<int, int>>? hourOfOptions = {};
    Map<String, Map<int, int>>? minuteOfOptions = {};
    Map<String, Map<int, DateTime>>? dateOfOptions = {};
    Map<String, Map<int, List<TechnicianEntity>>>? techOfOptions = {};

    for (var opt in entity.selectedOptions) {
      Map<int, int> hourOfOption = hourOfOptions[opt.id] ?? {};
      Map<int, int> minuteOfOption = minuteOfOptions[opt.id] ?? {};
      if (opt.time != null) {
        final [hour, minute] = opt.time!.split(":");
        final hourIdx = hourOfOption.keys.length;
        final minuteIdx = minuteOfOption.keys.length;
        hourOfOption[hourIdx] = int.tryParse(hour) ?? 0;
        minuteOfOption[minuteIdx] = int.tryParse(minute) ?? 0;
      }

      hourOfOptions[opt.id] = hourOfOption;
      minuteOfOptions[opt.id] = minuteOfOption;

      Map<int, DateTime> dateOfOption = dateOfOptions[opt.id] ?? {};
      if (opt.date != null) {
        final dateIdx = dateOfOption.keys.length;
        dateOfOption[dateIdx] = opt.date!;
      }
      dateOfOptions[opt.id] = dateOfOption;

      Map<int, List<TechnicianEntity>> techOfOption =
          techOfOptions[opt.id] ?? {};
      if (opt.technicians != null) {
        final techIdx = techOfOption.keys.length;
        techOfOption[techIdx] = opt.technicians!;
      }
      techOfOptions[opt.id] = techOfOption;
    }

    _bloc.add(OnCartItemEditEvent(
      selectedOptions: options,
      numOfOptions: numOfOptions,
      minuteOfOptions: minuteOfOptions,
      hourOfOptions: hourOfOptions,
      dateOfOptions: dateOfOptions,
      multiTimesOfOptions: multiTimesOfOptions,
      techOfOptions: techOfOptions,
    ));

    _bloc.add(OnInitializeEvent(packageServiceId: entity.id));
  }

  late CartEntity cartEntity;
  late CartItemEntity entity;

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BorderImage.network(
              url: entity.thumbnail,
              heightImage: UISizes.square.r24,
              widthImage: UISizes.square.r24,
              borderRadius: UISizes.square.r2,
            ),
            SizedBox(width: UISizes.square.r12),
            Expanded(
              child: UIText(
                title: entity.title.toUpperCase(),
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.primaryColor,
                maxLines: 2,
              ),
            ),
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
    return AppBlocBuilder(
      bloc: _bloc,
      builder: (context, isLoading) {
        return FlexibleScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: UISizes.height.h16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                child: UIText(
                  title: "Chọn thời gian cụ thể sử dụng dịch vụ",
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w700,
                  titleSize: UISizes.font.sp16,
                ),
              ),
              SizedBox(height: UISizes.height.h16),
              UIServiceSelectTimeContentList(
                cartEntity: cartEntity,
                bloc: _bloc,
              ),
              SizedBox(height: UISizes.height.h28),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                child: UIFullFillButton(
                  onPressed: () {
                    _onContinueSelectTime(context);
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.continuation,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onContinueSelectTime(BuildContext context) {
    Map<String, Map<int, DateTime>>? dateOfOptions = _bloc.state.dateOfOptions;
    Map<String, Map<int, int>>? hourOfOptions = _bloc.state.hourOfOptions;
    Map<String, Map<int, int>>? minuteOfOptions = _bloc.state.minuteOfOptions;
    Map<String, Map<int, int>>? surchargeOfOptions =
        _bloc.state.surchargeOfOptions;
    Map<String, Map<int, List<TechnicianEntity>>>? techOfOptions =
        _bloc.state.techOfOptions;
    Map<String, bool>? multiTimesOfOptions = _bloc.state.multiTimesOfOptions;
    List<CartItemOptionEntity>? selectedOptions = _bloc.state.selectedOptions;
    List<CartItemOptionEntity> options = [];
    final numOfOptions = dateOfOptions?.values.fold<int>(0, (total, map) {
          return total + map.length;
        }) ??
        0;

    final numOfHours = hourOfOptions?.values.fold<int>(0, (total, map) {
          return total + map.length;
        }) ??
        0;

    final numOfMinutes = minuteOfOptions?.values.fold<int>(0, (total, map) {
          return total + map.length;
        }) ??
        0;

    final numOfTechnicians = techOfOptions?.values.fold<int>(0, (total, map) {
          return total + map.length;
        }) ??
        0;

    for (CartItemOptionEntity sOptions in (selectedOptions ?? [])) {
      final multiTimesOfOption = multiTimesOfOptions?[sOptions.id];
      if (multiTimesOfOption ?? false) {
        if (dateOfOptions?[sOptions.id] == null ||
            dateOfOptions![sOptions.id]!.keys.isEmpty) {
          ToastUtils.show(
            context,
            message: "Vui lòng chọn đủ thông tin các trường!",
          );
          return;
        }
      } else {
        if (dateOfOptions?[sOptions.id] == null ||
            dateOfOptions![sOptions.id]!.keys.length != sOptions.numOfOption) {
          ToastUtils.show(
            context,
            message: "Vui lòng chọn đủ thông tin các trường!",
          );
          return;
        }
      }
    }

    if ((numOfOptions == 0) ||
        (numOfOptions != numOfHours || numOfHours != numOfMinutes)) {
      ToastUtils.show(
        context,
        message: "Vui lòng chọn đủ thông tin các trường!",
      );
      return;
    }

    /// [START] Check Num of technicians
    bool isEnoughTechnician = true;
    dateOfOptions?.forEach((optionId, dateOfOption) {
      final selectedOption = selectedOptions?.lastWhere((e) {
        return e.id == optionId;
      });
      Map<int, List<TechnicianEntity>> techOfOption =
          techOfOptions?[optionId] ?? {};

      int numOfTechOption =
          techOfOption.values.fold(0, (sum, techList) => sum + techList.length);
      if (selectedOption?.numOfOption != numOfTechOption) {
        isEnoughTechnician = false;
      }
    });

    if (!isEnoughTechnician) {
      ToastUtils.show(
        context,
        message: "Vui lòng chọn đủ thông tin các trường!",
      );

      return;
    }

    /// [END] Check Num of technicians

    dateOfOptions?.forEach((optionId, dateOfOption) {
      final selectedOption = selectedOptions?.lastWhere((e) {
        return e.id == optionId;
      });

      if (selectedOption != null) {
        dateOfOption.forEach((key, value) {
          final option = selectedOption.clone();
          option.uuid = const Uuid().v4();
          option.date = value;
          option.time =
              "${hourOfOptions![optionId]![key].toString().padLeft(2, '0')}:${minuteOfOptions![optionId]![key].toString().padLeft(2, '0')}";
          if (!(multiTimesOfOptions?[optionId] ?? false)) {
            option.numOfOption = 1;
          }
          option.timeSurcharge = surchargeOfOptions?[optionId]?[key] ?? 0;
          option.distanceSurcharge = 0;
          option.technicians = techOfOptions?[optionId]?[key];
          options.add(option);
        });
      }
    });

    delegate?.onTimeDialogConfirm(entity: entity, options: options);
    context.router.popForced();
  }
}

class UIServiceSelectTimeContentList extends StatelessWidget {
  final CartServiceItemEditBloc bloc;
  final CartEntity cartEntity;

  const UIServiceSelectTimeContentList({
    super.key,
    required this.cartEntity,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final selectedOptions =
        context.select<CartServiceItemEditBloc, List<CartItemOptionEntity>?>(
      (b) => b.state.selectedOptions,
    );

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemBuilder: (_, idx) {
        return UIServiceUpdateTimeWidget(
          bloc: bloc,
          cartEntity: cartEntity,
          entity: selectedOptions!.elementAt(idx),
        );
      },
      itemCount: selectedOptions?.length ?? 0,
    );
  }
}

class UIServiceUpdateTimeWidget extends StatelessWidget {
  final CartServiceItemEditBloc bloc;
  final CartItemOptionEntity entity;
  final CartEntity cartEntity;

  const UIServiceUpdateTimeWidget({
    super.key,
    required this.bloc,
    required this.cartEntity,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    final multiTimeOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, bool>?>((b) {
      return b.state.multiTimesOfOptions;
    });

    final dateOfOptions = context
        .select<CartServiceItemEditBloc, Map<String, Map<int, DateTime>>?>((b) {
      return b.state.dateOfOptions;
    });

    final hourOfOptions = context
        .select<CartServiceItemEditBloc, Map<String, Map<int, int>>?>((b) {
      return b.state.hourOfOptions;
    });

    final minuteOfOptions = context
        .select<CartServiceItemEditBloc, Map<String, Map<int, int>>?>((b) {
      return b.state.minuteOfOptions;
    });

    final surchargeOfOptions = context
        .select<CartServiceItemEditBloc, Map<String, Map<int, int>>?>((b) {
      return b.state.surchargeOfOptions;
    });

    final techOfOptions = context.select<CartServiceItemEditBloc,
        Map<String, Map<int, List<TechnicianEntity>>>?>((b) {
      return b.state.techOfOptions;
    });

    Map<int, DateTime> datesOfOption = dateOfOptions?[entity.id] ?? {};
    Map<int, int> hourOfOption = hourOfOptions?[entity.id] ?? {};
    Map<int, int> minuteOfOption = minuteOfOptions?[entity.id] ?? {};
    Map<int, List<TechnicianEntity>> techOfOption =
        techOfOptions?[entity.id] ?? {};
    Map<int, int> surchargeOfOption = surchargeOfOptions?[entity.id] ?? {};

    return Container(
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Column(
        children: [
          Row(
            children: [
              UIText(
                title: entity.title,
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.primary,
              ),
              const Spacer(),
              UIText(
                title: "SL: ${entity.numOfOption}",
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.title,
                fontStyle: FontStyle.italic,
              ),
              const Spacer(),
              Row(children: [
                CustomSwitch(
                  value: multiTimeOfOptions?[entity.id] ?? false,
                  onChanged: (newValue) {
                    bloc.add(ToggleMultipleOption(option: entity));
                  },
                  width: UISizes.square.r36,
                  height: UISizes.square.r20,
                  activeColor: UIColors.primary,
                  inactiveColor: Colors.grey,
                ),
                SizedBox(width: UISizes.width.w8),
                UIText(
                  title: "Cùng thời gian",
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w500,
                  titleColor: UIColors.title,
                ),
              ]),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) {
              return Column(
                children: [
                  Row(
                    children: [
                      UIDateCalendarField(
                        selectedDate: datesOfOption[idx] ?? DateTime.now(),
                        onChanged: (DateTime newValue) {
                          bloc.add(ChangeBookingDateEvent(
                            datetime: newValue,
                            idx: idx,
                            option: entity,
                          ));
                        },
                      ),
                      SizedBox(width: UISizes.width.w12),
                      const Spacer(),
                      UiHourMinuteField(
                        hour: hourOfOption[idx],
                        minute: minuteOfOption[idx],
                        onChanged: (hour, minute) {
                          bloc.add(ChangeBookingHourMinuteEvent(
                            hour: hour,
                            minute: minute,
                            idx: idx,
                            option: entity,
                            cartEntity: cartEntity,
                          ));
                        },
                      ),
                    ],
                  ),
                  if (surchargeOfOption[idx] != null &&
                      surchargeOfOption[idx] != -1) ...[
                    SizedBox(height: UISizes.height.h12),
                    UIRichText(
                      title:
                          "Bạn đang chọn thời gian ngoài giờ phục vụ. Phí phụ thu thêm: *${MoneyUtils.getServiceMoney(price: surchargeOfOption[idx]!, discount: 0)} đ*",
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.red500,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                  SizedBox(height: UISizes.height.h12),
                  if (multiTimeOfOptions?[entity.id] == true) ...[
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(height: UISizes.height.h12);
                      },
                      itemBuilder: (_, jdx) {
                        if (techOfOption[idx] != null &&
                            techOfOption[idx]!.isNotEmpty &&
                            jdx < techOfOption[idx]!.length) {
                          final technician = techOfOption[idx]!.elementAt(jdx);
                          return UIServiceUpdateTechnicianWidget(
                            technician: technician,
                            onTechnicianUpdate: () {
                              onTechnicianUpdate(
                                  context, idx, entity.numOfOption);
                            },
                          );
                        }
                        return UIServiceUpdateTechnicianWidget(
                          onTechnicianUpdate: () {
                            onTechnicianUpdate(
                                context, idx, entity.numOfOption);
                          },
                        );
                      },
                      itemCount: entity.numOfOption,
                    ),
                  ],
                  if (!(multiTimeOfOptions?[entity.id] == true)) ...[
                    if (techOfOption[idx] != null &&
                        techOfOption[idx]!.isNotEmpty) ...[
                      UIServiceUpdateTechnicianWidget(
                        technician: techOfOption[idx]!.first,
                        onTechnicianUpdate: () {
                          onTechnicianUpdate(context, idx, 1);
                        },
                      ),
                    ],
                    if (techOfOption[idx] == null ||
                        techOfOption[idx]!.isEmpty) ...[
                      UIServiceUpdateTechnicianWidget(
                        onTechnicianUpdate: () {
                          onTechnicianUpdate(context, idx, 1);
                        },
                      ),
                    ],
                  ],
                ],
              );
            },
            separatorBuilder: (_, __) {
              return Container(
                color: UIColors.enableBorder,
                height: UISizes.height.h1,
                width: double.maxFinite,
                margin: EdgeInsets.symmetric(vertical: UISizes.height.h12),
              );
            },
            itemCount: (multiTimeOfOptions?[entity.id] == true)
                ? 1
                : entity.numOfOption,
          ),
        ],
      ),
    );
  }

  void onTechnicianUpdate(BuildContext context, int idx, int? limited) {
    CartServiceItemSelectTechnicianDialog(
      entity: entity,
      idx: idx,
      limited: limited ?? 0,
    )
      ..initialize(context: context)
      ..show();
  }
}

class UIServiceUpdateTechnicianWidget extends StatelessWidget {
  final int? idx;
  final TechnicianEntity? technician;
  final VoidCallback? onTechnicianUpdate;

  const UIServiceUpdateTechnicianWidget({
    super.key,
    this.idx,
    this.technician,
    this.onTechnicianUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: UISizes.height.h24,
      child: Row(children: [
        UIText(
          title: "Kỹ thuật viên ${(idx == null) ? "" : (idx! + 1)}",
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w400,
          titleColor: UIColors.title,
        ),
        SizedBox(width: UISizes.width.w8),
        const Spacer(),
        Row(
          children: [
            if (technician == null) ...[
              UIText(
                title: "Chưa chọn kỹ thuật viên",
                titleColor: UIColors.hint,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.italic,
              ),
            ],
            if (technician != null) ...[
              BorderImage.network(
                url: technician!.thumbnail,
                borderRadius: UISizes.square.r2,
                widthImage: UISizes.square.r16,
                heightImage: UISizes.square.r16,
              ),
              SizedBox(width: UISizes.width.w8),
              UIText(
                title: technician!.name,
                titleColor: UIColors.title,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w500,
              ),
            ],
            SizedBox(width: UISizes.width.w8),
            GestureDetector(
              onTap: onTechnicianUpdate,
              child: Container(
                width: UISizes.square.r20,
                height: UISizes.square.r20,
                margin: EdgeInsets.only(left: UISizes.square.r8),
                child: SvgPicture.asset(
                  UISvgs.editSvg,
                  colorFilter: ColorFilter.mode(
                    UIColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ]),
    );
  }
}
