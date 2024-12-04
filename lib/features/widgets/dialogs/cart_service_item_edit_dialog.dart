part of 'dialogs.dart';

typedef SelectOptionCallback = void Function(PackageServiceOptionEntity);
typedef IncreaseOptionCallback = void Function(int);
typedef DecreaseOptionCallback = void Function(int);

mixin CartServiceItemEditDialogDelegate {
  void onConfirm({
    required CartItemEntity entity,
    required CartItemOptionEntity bookingOption,
    required int numOfOption,
    required DateTime bookingTime,
    required TechnicianEntity bookingTechnician,
  });
}

class CartServiceItemEditDialog extends BaseDialog {
  late CartServiceItemEditBloc _bloc;
  late CartServiceItemEditDialogDelegate? delegate;

  CartServiceItemEditDialog({required this.entity}) {
    _bloc = CartServiceItemEditBloc(
      fetchPackageService: domainLocator.get(),
      fetchTechnicians: domainLocator.get(),
    );
    _bloc.add(OnInitializeEvent(packageServiceId: entity.id));
  }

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
            UIText(
              title: entity.title.toUpperCase(),
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.primaryColor,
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
    return AppBlocBuilder(
      bloc: _bloc,
      builder: (context, isLoading) {
        return Expanded(
          child: ListView(
            children: [
              SizedBox(height: UISizes.height.h16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                child: BlocSelector<CartServiceItemEditBloc,
                    CartServiceItemEditState, CartItemOptionEntity?>(
                  selector: (state) => state.optionSelected,
                  builder: (ctx, optionSelected) {
                    final packageServiceEntity = ctx
                        .select<CartServiceItemEditBloc, PackageServiceEntity?>(
                      (b) => b.state.entity,
                    );

                    if (optionSelected == null &&
                        packageServiceEntity != null &&
                        packageServiceEntity.options.isNotEmpty) {
                      _bloc.add(SelectPackageOption(
                        option: packageServiceEntity.options.first,
                      ));
                    }

                    return UsingServiceTimesWidget(
                      optionSelected: optionSelected,
                      packageServiceEntity: packageServiceEntity,
                      entity: entity,
                      onSelected: (option) {
                        _bloc.add(SelectPackageOption(option: option));
                      },
                      onIncrease: (newValue) {
                        _bloc.add(PackageOptionAmountChanged(
                          numOfOption: newValue,
                        ));
                      },
                      onDecrease: (newValue) {
                        _bloc.add(PackageOptionAmountChanged(
                          numOfOption: newValue,
                        ));
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: UISizes.height.h16),
              BlocSelector<CartServiceItemEditBloc, CartServiceItemEditState,
                  DateTime?>(
                selector: (state) => state.bookingDate,
                builder: (_, date) {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: UISizes.square.r16,
                    ),
                    child: UIServiceUpdateTimeWidget(
                      selectedDate: date ?? DateTime.now(),
                      onChanged: (datetime) {
                        _bloc.add(ChangeBookingDateEvent(datetime: datetime));
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: UISizes.height.h16),
              UIServiceUpdateTechnicianWidget(
                bloc: _bloc,
              ),
              SizedBox(height: UISizes.height.h28),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                child: UIFullFillButton(
                  onPressed: () {
                    final TechnicianEntity? bookingTechnician =
                        _bloc.state.technicianSelected;
                    final DateTime? bookingTime = _bloc.state.bookingDate;
                    final int? numOfOption = _bloc.state.numOfOption;
                    final bookingOption = _bloc.state.optionSelected;
                    if (bookingTechnician != null &&
                        bookingTime != null &&
                        bookingOption != null &&
                        (numOfOption != null && numOfOption != 0)) {
                      delegate?.onConfirm(
                        entity: entity,
                        bookingOption: bookingOption,
                        numOfOption: numOfOption,
                        bookingTime: bookingTime,
                        bookingTechnician: bookingTechnician,
                      );
                      context.router.popForced();
                    } else {
                      ToastUtils.show(
                        context,
                        message: "Vui lòng chọn đủ các trường!",
                      );
                    }
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.confirm,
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
}

class UIServiceUpdateTechnicianWidget extends StatelessWidget {
  final CartServiceItemEditBloc bloc;
  static const kNumOfTechInFrame = 4;
  const UIServiceUpdateTechnicianWidget({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<CartServiceItemEditBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  UIText(
                    title: context.technician,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                  const Spacer(),
                  UIText(
                    title: "${context.selected}:",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w300,
                    titleColor: UIColors.title,
                  ),
                  SizedBox(width: UISizes.width.w12),
                  BlocSelector<CartServiceItemEditBloc,
                      CartServiceItemEditState, List<TechnicianEntity>>(
                    selector: (state) => state.technicians,
                    builder: (context, technicians) {
                      final selected = context
                          .select<CartServiceItemEditBloc, TechnicianEntity?>(
                        (state) => state.state.technicianSelected,
                      );

                      return UIText(
                        title:
                            "${selected != null ? 1 : 0}/${technicians.length}",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              UIText(
                title: "35  Thái Phiên, Phước Ninh, Hải Châu, Đà Nẵng",
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
                fontStyle: FontStyle.italic,
              ),
              SizedBox(height: UISizes.height.h12),
            ],
          ),
        ),
        Visibility(
          visible: isInitialLoading,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) {
              return LoadingSkeleton(
                height: UISizes.height.h80,
                width: double.maxFinite,
                borderRadius: UISizes.square.r8,
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemCount: 3,
          ),
        ),
        Visibility(
          visible: !isInitialLoading,
          child: BlocSelector<CartServiceItemEditBloc, CartServiceItemEditState,
              List<TechnicianEntity>>(
            selector: (state) => state.technicians,
            builder: (context, technicians) {
              if (technicians.isEmpty) {
                return const SizedBox.shrink();
              }

              final selected =
                  context.select<CartServiceItemEditBloc, TechnicianEntity?>(
                (state) => state.state.technicianSelected,
              );

              return Column(
                children: [
                  SizedBox(
                    height: _getTechnicianViewHeight(technicians.length),
                    child: PageView.builder(
                      itemBuilder: (_, int idx) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(width: UISizes.square.r16),
                                _buildTechnicianItem(
                                    idx, 0, technicians, selected),
                                SizedBox(width: UISizes.width.w12),
                                _buildTechnicianItem(
                                    idx, 1, technicians, selected),
                                SizedBox(width: UISizes.square.r16),
                              ],
                            ),
                            SizedBox(height: UISizes.height.h12),
                            Row(
                              children: [
                                SizedBox(width: UISizes.square.r16),
                                _buildTechnicianItem(
                                    idx, 2, technicians, selected),
                                SizedBox(width: UISizes.width.w12),
                                _buildTechnicianItem(
                                    idx, 3, technicians, selected),
                                SizedBox(width: UISizes.square.r16),
                              ],
                            )
                          ],
                        );
                      },
                      itemCount: _getNumOfTechnicianFrame(technicians.length),
                    ),
                  ),
                  DotsIndicator(
                    dotsCount: _getNumOfTechnicianFrame(technicians.length),
                    position: 0,
                    decorator: DotsDecorator(
                      spacing: EdgeInsets.symmetric(
                        horizontal: UISizes.square.r4,
                        vertical: UISizes.height.h8,
                      ),
                      size: Size.square(UISizes.square.r6),
                      activeSize: Size(UISizes.square.r16, UISizes.square.r6),
                      activeShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(UISizes.square.r6),
                      ),
                      activeColor: UIColors.primaryColor,
                      color: UIColors.lightPrimaryColor,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        SizedBox(height: UISizes.height.h12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: UIText(
            title: context.additionalChargeFree("7km", "100.000 đ/km"),
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.red500,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildTechnicianItem(
    int idx,
    int frameIdx,
    List<TechnicianEntity> entities,
    TechnicianEntity? selectedEntity,
  ) {
    if ((idx * kNumOfTechInFrame + frameIdx) >= entities.length) {
      return const SizedBox.shrink();
    }
    final entity = entities.elementAt(idx * kNumOfTechInFrame + frameIdx);
    return Flexible(
      child: UITechnicianHalfItem(
        entity: entity,
        onDetailPressed: () {},
        onSelectedPressed: (entity) {
          bloc.add(SelectTechnicianEvent(entity: entity));
        },
        border: Border.all(color: UIColors.packageDot),
        selectedBorder: Border.all(color: UIColors.focusBorder),
        isSelected: selectedEntity?.id == entity.id,
      ),
    );
  }

  double _getTechnicianViewHeight(int numOfTechnicians) {
    if (numOfTechnicians <= kNumOfTechInFrame / 2) {
      return UISizes.height.h396 / 2;
    }
    return UISizes.height.h396;
  }

  int _getNumOfTechnicianFrame(int numOfTechnicians) {
    return (numOfTechnicians ~/ kNumOfTechInFrame) +
        (numOfTechnicians % kNumOfTechInFrame == 0 ? 0 : 1);
  }
}

class UIServiceUpdateTimeWidget extends StatelessWidget {
  final DateTime selectedDate;
  final OnDateTimeSelected? onChanged;

  const UIServiceUpdateTimeWidget({
    super.key,
    required this.selectedDate,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            UIText(
              title: context.selectCalendar,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            UIMonthCalendarField(
              selectedDate: selectedDate,
              onChanged: onChanged,
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        TableCalendar(
          firstDay: selectedDate.subtract(const Duration(days: 365)),
          lastDay: selectedDate.add(const Duration(days: 365)),
          focusedDay: selectedDate,
          pageJumpingEnabled: true,
          pageAnimationEnabled: false,
          headerVisible: false,
          daysOfWeekVisible: false,
          calendarFormat: CalendarFormat.week,
          rowHeight: UISizes.height.h46,
          onDaySelected: (datetime, _) {
            onChanged?.call(datetime);
          },
          calendarStyle: const CalendarStyle(
            isTodayHighlighted: false,
          ),
          calendarBuilders: CalendarBuilders(
            prioritizedBuilder: (context, day, focusedDay) {
              return Container(
                decoration: BoxDecoration(
                  color: DatetimeUtils.isEquals(selectedDate, day)
                      ? UIColors.lightBlue100
                      : UIColors.white,
                  borderRadius: BorderRadius.circular(UISizes.square.r5),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: UISizes.square.r4,
                ),
                constraints: BoxConstraints(
                  minWidth: UISizes.width.w46,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UIText(
                      title: day.day.toString(),
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                    ),
                    UIText(
                      title: DatetimeUtils.toDateOfWeek(context, day),
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: UISizes.height.h12),
        UIText(
          title: context.serveTime,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w400,
          titleColor: UIColors.text,
        ),
        SizedBox(height: UISizes.height.h8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const UIHourField(hour: 10),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r16,
              ),
              child: UIText(
                title: ":",
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.text,
              ),
            ),
            const UIMinuteField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(
          color: UIColors.enableBorder,
          height: UISizes.height.h1,
        ),
      ],
    );
  }
}

class UsingServiceTimesWidget extends StatelessWidget {
  final PackageServiceEntity? packageServiceEntity;
  final CartItemEntity entity;
  final CartItemOptionEntity? optionSelected;
  final int? numOfOption;
  final SelectOptionCallback? onSelected;
  final IncreaseOptionCallback? onIncrease;
  final DecreaseOptionCallback? onDecrease;

  const UsingServiceTimesWidget({
    super.key,
    this.packageServiceEntity,
    required this.entity,
    this.numOfOption,
    this.optionSelected,
    this.onSelected,
    this.onDecrease,
    this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<CartServiceItemEditBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    return Wrap(
      runSpacing: UISizes.square.r12,
      children: [
        UIText(
          title: context.serviceUsedTime,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        Visibility(
          visible: isInitialLoading,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) {
              return LoadingSkeleton(
                height: UISizes.height.h80,
                width: double.maxFinite,
                borderRadius: UISizes.square.r8,
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemCount: 3,
          ),
        ),
        Visibility(
          visible: !isInitialLoading,
          child: BlocSelector<CartServiceItemEditBloc, CartServiceItemEditState,
              int?>(
            selector: (state) => state.numOfOption,
            builder: (_, numOfOption) {
              return ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, idx) {
                  final option = packageServiceEntity!.options.elementAt(idx);
                  return UsedTimeServiceItem(
                    isSelected: optionSelected?.id == option.id,
                    entity: option,
                    onSelected: onSelected,
                    numOfOption: optionSelected?.id == option.id
                        ? (numOfOption ?? 0)
                        : 0,
                    onDecrease: onDecrease,
                    onIncrease: onIncrease,
                  );
                },
                separatorBuilder: (_, __) {
                  return SizedBox(height: UISizes.height.h16);
                },
                itemCount: packageServiceEntity?.options.length ?? 0,
              );
            },
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(
          color: UIColors.enableBorder,
          height: UISizes.height.h1,
        ),
      ],
    );
  }
}

class UsedTimeServiceItem extends StatelessWidget {
  final PackageServiceOptionEntity entity;
  final bool isSelected;
  final SelectOptionCallback? onSelected;
  final int numOfOption;
  final IncreaseOptionCallback? onIncrease;
  final DecreaseOptionCallback? onDecrease;

  const UsedTimeServiceItem({
    super.key,
    required this.entity,
    this.isSelected = false,
    this.numOfOption = 0,
    this.onSelected,
    this.onDecrease,
    this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onSelected?.call(entity);
      },
      child: Container(
        decoration: BoxDecoration(
          color: UIColors.lightBlue50,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          border: Border.all(
            color: isSelected ? UIColors.primary : UIColors.lightBlue50,
          ),
        ),
        padding: EdgeInsets.only(
          top: UISizes.square.r8,
          bottom: UISizes.square.r8,
          left: UISizes.square.r16,
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: entity.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w500,
                  titleColor: UIColors.title,
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    UIText(
                      title: context.vnd(MoneyUtils.getServiceMoney(
                        price: entity.price,
                        discount: entity.discount,
                      )),
                      titleSize: UISizes.font.sp18,
                      fontWeight: FontWeight.w700,
                      titleColor: UIColors.primaryColor,
                    ),
                    SizedBox(width: UISizes.square.r8),
                    Visibility(
                      visible: entity.discount != 0,
                      child: UIText(
                        title: context.vnd(MoneyUtils.getServiceMoney(
                          price: entity.price,
                          discount: 0,
                        )),
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w300,
                        titleColor: UIColors.title,
                        fontStyle: FontStyle.italic,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            Row(children: [
              UIIconButton(
                onPressed: () {
                  if (!isSelected) {
                    return;
                  }
                  if (numOfOption == 0) {
                    return;
                  }
                  onDecrease?.call(numOfOption - 1);
                },
                background: Colors.transparent,
                child: SvgPicture.asset(
                  UISvgs.fullMinusSvg,
                  colorFilter: ColorFilter.mode(
                    (isSelected && numOfOption != 0)
                        ? UIColors.primary
                        : UIColors.gray500,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Container(
                width: UISizes.width.w20,
                alignment: Alignment.center,
                child: UIText(
                  title: numOfOption.toString(),
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w400,
                  titleColor: UIColors.title,
                ),
              ),
              UIIconButton(
                onPressed: () {
                  if (!isSelected) {
                    return;
                  }
                  onDecrease?.call(numOfOption + 1);
                },
                background: Colors.transparent,
                child: SvgPicture.asset(
                  UISvgs.fullPlusSvg,
                  colorFilter: ColorFilter.mode(
                    isSelected ? UIColors.primary : UIColors.gray500,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
