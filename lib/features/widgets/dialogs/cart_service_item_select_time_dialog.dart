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
  late PaymentBloc _paymentBloc;
  final double? initialLat;
  final double? initialLon;

  CartServiceItemSelectTimeDialog({
    required this.cartEntity,
    required this.entity,
    this.initialLat,
    this.initialLon,
  }) {
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
    _paymentBloc = featureLocator.get<PaymentBloc>();
    final Map<String, int> numOfOptions = {};
    final Map<String, bool> multiTimesOfOptions = {};
    final List<CartItemOptionEntity> options = [];

    final prevMulti = _bloc.state.multiTimesOfOptions ?? {};

    for (var opt in entity.selectedOptions) {
      final cloned = opt.clone();
      numOfOptions[cloned.id] =
          (numOfOptions[cloned.id] ?? 0) + cloned.numOfOption;
      final i = options.indexWhere((e) => e.id == cloned.id);
      if (i == -1) {
        options.add(cloned..numOfOption = cloned.numOfOption);
        if (prevMulti.containsKey(cloned.id)) {
          multiTimesOfOptions[cloned.id] = prevMulti[cloned.id]!;
        } else {
          multiTimesOfOptions[cloned.id] =
              (opt.date == null || opt.time == null);
        }
      }
    }

    final Map<String, Map<int, int>> hourOfOptions = {};
    final Map<String, Map<int, int>> minuteOfOptions = {};
    final Map<String, Map<int, DateTime>> dateOfOptions = {};
    final Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>
        techOfOptions = {};

    for (var opt in entity.selectedOptions) {
      final oId = opt.id;

      final hMap = hourOfOptions[oId] ?? <int, int>{};
      final mMap = minuteOfOptions[oId] ?? <int, int>{};
      if (opt.time != null) {
        final parts = opt.time!.split(':');
        hMap[0] = int.tryParse(parts[0]) ?? 0;
        mMap[0] = int.tryParse(parts[1]) ?? 0;
      }
      hourOfOptions[oId] = hMap;
      minuteOfOptions[oId] = mMap;

      final dMap = dateOfOptions[oId] ?? <int, DateTime>{};
      if (opt.date != null) {
        dMap[0] = opt.date!;
      }
      dateOfOptions[oId] = dMap;

      final pool = _bloc.state.technicians;
      final tMap = techOfOptions[oId] ??
          <int, List<ExpertiseTechnicianDistanceEntity>>{};
      if (opt.technicians != null && opt.technicians!.isNotEmpty) {
        final mapped = <ExpertiseTechnicianDistanceEntity>[];
        for (final t in opt.technicians!) {
          final key1 = t.id.trim();
          final key2 = t.technician.id.trim();
          for (final it in pool) {
            if (it is ExpertiseTechnicianDistanceEntity) {
              if (it.id == key1 || it.technician.id == key2) {
                mapped.add(it);
                break;
              }
            }
          }
        }
        if (mapped.isNotEmpty) {
          tMap[0] = mapped;
        }
      }
      techOfOptions[oId] = tMap;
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

    _bloc.add(ResolveLocationEvent(
      currentLat: initialLat ?? _paymentBloc.state.currentLat,
      currentLon: initialLon ?? _paymentBloc.state.currentLon,
    ));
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
                  title: context.selectSpecificServiceTime,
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
                  onPressed: () => _onContinueSelectTime(context),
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
    final dateOfOptions = _bloc.state.dateOfOptions ?? {};
    final hourOfOptions = _bloc.state.hourOfOptions ?? {};
    final minuteOfOptions = _bloc.state.minuteOfOptions ?? {};
    final surchargeOfOptions = _bloc.state.surchargeOfOptions ?? {};
    final techOfOptions = _bloc.state.techOfOptions ?? {};
    final selectedOptions = _bloc.state.selectedOptions ?? [];

    for (final s in selectedOptions) {
      final d = dateOfOptions[s.id]?[0];
      final h = hourOfOptions[s.id]?[0];
      final m = minuteOfOptions[s.id]?[0];
      if (d == null || h == null || m == null) {
        ToastUtils.show(context, message: context.pleaseFillAllRequiredFields);
        return;
      }
      final scheduled = DateTime(d.year, d.month, d.day, h, m);
      if (scheduled.isBefore(DateTime.now())) {
        ToastUtils.show(context,
            message:
                'Thời gian đã qua, vui lòng chọn thời gian trong tương lai.');
        return;
      }
    }

    final List<CartItemOptionEntity> out = [];
    for (final selected in selectedOptions) {
      final d = dateOfOptions[selected.id]![0]!;
      final h = hourOfOptions[selected.id]![0]!;
      final m = minuteOfOptions[selected.id]![0]!;
      final surcharge = surchargeOfOptions[selected.id]?[0] ?? 0;

      final picked = techOfOptions[selected.id]?[0] ??
          const <ExpertiseTechnicianDistanceEntity>[];
      for (int i = 0; i < selected.numOfOption; i++) {
        final opt = selected.clone();
        opt.uuid = const Uuid().v4();
        opt.date = d;
        opt.time =
            "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}";
        opt.numOfOption = 1;
        opt.timeSurcharge = surcharge;
        opt.distanceSurcharge = 0;

        final tech = (i < picked.length) ? picked[i] : null;
        if (tech != null) {
          opt.technicians = [
            ExpertiseTechnicianDistanceEntity(
              id: tech.technician.id,
              technician: tech.technician,
              distanceString: tech.distanceString,
              totalComment: tech.totalComment,
              updatedAt: tech.updatedAt,
              createdAt: tech.createdAt,
            ),
          ];
        } else {
          opt.technicians = [];
        }

        out.add(opt);
      }
    }

    delegate?.onTimeDialogConfirm(entity: entity, options: out);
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
      separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h16),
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

  void _setNow(BuildContext context) {
    final now = DateTime.now();
    bloc.add(ChangeBookingDateEvent(
      datetime: DateTime(now.year, now.month, now.day),
      idx: 0,
      option: entity,
    ));
    bloc.add(ChangeBookingHourMinuteEvent(
      cartEntity: cartEntity,
      option: entity,
      idx: 0,
      hour: now.hour,
      minute: now.minute,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final multiTimeOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, bool>?>(
      (b) => b.state.multiTimesOfOptions,
    );

    final dateOfOptions = context
        .select<CartServiceItemEditBloc, Map<String, Map<int, DateTime>>?>(
      (b) => b.state.dateOfOptions,
    );

    final hourOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, Map<int, int>>?>(
      (b) => b.state.hourOfOptions,
    );

    final minuteOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, Map<int, int>>?>(
      (b) => b.state.minuteOfOptions,
    );

    final surchargeOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, Map<int, int>>?>(
      (b) => b.state.surchargeOfOptions,
    );

    final techOfOptions = context.select<CartServiceItemEditBloc,
        Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>?>(
      (b) => b.state.techOfOptions,
    );

    final datesOfOption = dateOfOptions?[entity.id] ?? {};
    final hourOfOption = hourOfOptions?[entity.id] ?? {};
    final minuteOfOption = minuteOfOptions?[entity.id] ?? {};
    final surchargeOfOption = surchargeOfOptions?[entity.id] ?? {};
    final techOfOption = techOfOptions?[entity.id] ?? {};

    List<TechnicianEntity> _toTechList(
        List<ExpertiseTechnicianDistanceEntity> l) {
      return l
          .map((e) => TechnicianEntity(
                id: e.technician.id,
                name: e.technician.name,
                thumbnail: e.technician.thumbnail,
                expertiseId: e.id,
                description: e.technician.description,
                isFavorite: e.technician.isFavorite,
                images: e.technician.images,
                averageStar: e.technician.averageStar,
              ))
          .toList();
    }

    TechnicianEntity? _techAt(int j) {
      final l = techOfOption[0] ?? const <ExpertiseTechnicianDistanceEntity>[];
      if (j < 0 || j >= l.length) return null;
      return _toTechList(l)[j];
    }

    final useNow = multiTimeOfOptions?[entity.id] ?? false;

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
                title: context.numOfOptionFormatted(entity.numOfOption),
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.title,
                fontStyle: FontStyle.italic,
              ),
              const Spacer(),
              Row(
                children: [
                  CustomSwitch(
                    value: useNow,
                    onChanged: (newValue) {
                      bloc.add(ToggleMultipleOption(option: entity));
                      if (newValue) _setNow(context);
                    },
                    width: UISizes.square.r36,
                    height: UISizes.square.r20,
                    activeColor: UIColors.primary,
                    inactiveColor: Colors.grey,
                  ),
                  SizedBox(width: UISizes.width.w8),
                  UIText(
                    title: context.now,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w500,
                    titleColor: UIColors.title,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          if (!useNow) ...[
            Row(
              children: [
                UIDateCalendarField(
                  selectedDate: datesOfOption[0],
                  onChanged: (DateTime newValue) {
                    bloc.add(ChangeBookingDateEvent(
                      datetime: newValue,
                      idx: 0,
                      option: entity,
                    ));
                  },
                ),
                SizedBox(width: UISizes.width.w12),
                const Spacer(),
                UiHourMinuteField(
                  hour: hourOfOption[0],
                  minute: minuteOfOption[0],
                  onChanged: (hour, minute) {
                    bloc.add(ChangeBookingHourMinuteEvent(
                      hour: hour,
                      minute: minute,
                      idx: 0,
                      option: entity,
                      cartEntity: cartEntity,
                    ));
                  },
                ),
              ],
            ),
            if (surchargeOfOption[0] != null && surchargeOfOption[0] != -1) ...[
              SizedBox(height: UISizes.height.h12),
              UIRichText(
                title:
                    "Bạn đang chọn thời gian ngoài giờ phục vụ. Phí phụ thu thêm: *${MoneyUtils.getServiceMoney(price: surchargeOfOption[0]!, discount: 0)} đ*",
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.red500,
                fontStyle: FontStyle.italic,
              ),
            ],
          ],
          SizedBox(height: UISizes.height.h12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
            itemBuilder: (_, jdx) {
              return UIServiceUpdateTechnicianWidget(
                idx: jdx,
                technician: _techAt(jdx),
                onTechnicianUpdate: () {
                  onTechnicianUpdate(context, 0, entity.numOfOption);
                },
              );
            },
            itemCount: entity.numOfOption,
          ),
        ],
      ),
    );
  }

  void onTechnicianUpdate(BuildContext context, int idxKey0, int? limited) {
    CartServiceItemSelectTechnicianDialog(
      entity: entity,
      idx: 0,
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
          title: "${context.technicianNumber} ${(idx ?? 0) + 1}",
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
                title: context.technicianNotSelected,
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
