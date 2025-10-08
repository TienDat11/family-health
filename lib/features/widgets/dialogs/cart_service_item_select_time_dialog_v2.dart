part of 'dialogs.dart';

mixin CartServiceItemTimeDialogV2Delegate {
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  });
}

class CartServiceItemSelectTimeDialogV2 extends BaseDialog {
  late final CartServiceItemEditBloc _bloc;
  late final PaymentBloc _paymentBloc;
  final double? initialLat;
  final double? initialLon;
  final bool editTimeOnly;
  CartServiceItemTimeDialogV2Delegate? delegate;
  final CartEntity cartEntity;
  final CartItemEntity entity;
  final BookingFlowMode flowMode;
  final Future<void> Function()? onAddToCart;
  final VoidCallback? onPurchaseNavigate;

  CartServiceItemSelectTimeDialogV2({
    required this.cartEntity,
    required this.entity,
    required this.flowMode,
    this.initialLat,
    this.initialLon,
    this.editTimeOnly = false,
    this.onAddToCart,
    this.onPurchaseNavigate,
  }) {
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
    _paymentBloc = featureLocator.get<PaymentBloc>();

    final Map<String, int> numOfOptions = {};
    final Map<String, bool> multiTimesOfOptions = {};
    final List<CartItemOptionEntity> options = [];

    bool _isBookingNow(CartItemOptionEntity opt) {
      try {
        if (opt.date == null || opt.time == null) return false;
        final parts = opt.time!.split(':');
        final h = int.tryParse(parts.elementAt(0)) ?? 0;
        final m = int.tryParse(parts.elementAt(1)) ?? 0;
        final scheduled =
            DateTime(opt.date!.year, opt.date!.month, opt.date!.day, h, m);
        final now = DateTime.now();
        final sameDay = scheduled.year == now.year &&
            scheduled.month == now.month &&
            scheduled.day == now.day;
        if (!sameDay) return false;
        final diff = scheduled.difference(now).inMinutes.abs();
        return diff <= 10;
      } catch (_) {
        return false;
      }
    }

    for (final opt in entity.selectedOptions) {
      final cloned = opt.clone();
      numOfOptions[cloned.id] =
          cloned.numOfOption == 0 ? 1 : cloned.numOfOption;
      final idx = options.indexWhere((e) => e.id == cloned.id);
      if (idx != -1) {
        options[idx].numOfOption += 1;
      } else {
        options.add(cloned);
      }
      multiTimesOfOptions[cloned.id] = _isBookingNow(cloned);
    }

    final Map<String, Map<int, int>> hourOfOptions = {};
    final Map<String, Map<int, int>> minuteOfOptions = {};
    final Map<String, Map<int, DateTime>> dateOfOptions = {};
    final Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>
        techOfOptions = {};

    for (final opt in entity.selectedOptions) {
      final id = opt.id;

      final hourMap = <int, int>{};
      final minuteMap = <int, int>{};
      if (opt.time != null) {
        final parts = opt.time!.split(':');
        hourMap[0] = int.tryParse(parts[0]) ?? 0;
        minuteMap[0] = int.tryParse(parts[1]) ?? 0;
      }
      hourOfOptions[id] = hourMap;
      minuteOfOptions[id] = minuteMap;

      final dateMap = <int, DateTime>{};
      if (opt.date != null) {
        dateMap[0] = opt.date!;
      }
      dateOfOptions[id] = dateMap;

      final techMap = <int, List<ExpertiseTechnicianDistanceEntity>>{};
      if ((opt.technicians ?? []).isNotEmpty) {
        techMap[0] =
            List<ExpertiseTechnicianDistanceEntity>.from(opt.technicians!);
      }
      techOfOptions[id] = techMap;
    }

    _bloc
      ..add(CartServiceItemClearEvent())
      ..add(
        OnCartItemEditEvent(
          selectedOptions: options,
          numOfOptions: numOfOptions,
          minuteOfOptions: minuteOfOptions,
          hourOfOptions: hourOfOptions,
          dateOfOptions: dateOfOptions,
          multiTimesOfOptions: multiTimesOfOptions,
          techOfOptions: techOfOptions,
        ),
      )
      ..add(
        OnInitializeEvent(
          packageServiceId: entity.id,
          currentLat: initialLat ?? _paymentBloc.state.currentLat,
          currentLon: initialLon ?? _paymentBloc.state.currentLon,
        ),
      );
  }

  bool _didFinalize = false;

  List<CartItemOptionEntity> _buildDraftOptions() {
    final s = _bloc.state;
    final selected = s.selectedOptions ?? [];
    final dateOf = s.dateOfOptions ?? {};
    final hourOf = s.hourOfOptions ?? {};
    final minuteOf = s.minuteOfOptions ?? {};
    final surchargeOf = s.surchargeOfOptions ?? {};
    final techOf = s.techOfOptions ?? {};
    final out = <CartItemOptionEntity>[];
    for (final base in selected) {
      final id = base.id;
      final dMap = dateOf[id] ?? const {};
      final hMap = hourOf[id] ?? const {};
      final mMap = minuteOf[id] ?? const {};
      if (!(dMap.containsKey(0) &&
          hMap.containsKey(0) &&
          mMap.containsKey(0))) {
        continue;
      }
      final d = dMap[0]!;
      final h = hMap[0] ?? 0;
      final m = mMap[0] ?? 0;
      final sc = (surchargeOf[id]?[0] ?? 0);
      final distList =
          techOf[id]?[0] ?? const <ExpertiseTechnicianDistanceEntity>[];
      final copies = base.numOfOption <= 0 ? 1 : base.numOfOption;
      for (int i = 0; i < copies; i++) {
        final opt = base.clone();
        opt.uuid = const Uuid().v4();
        opt.date = d;
        opt.time =
            "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}";
        opt.numOfOption = 1;
        opt.timeSurcharge = sc;
        opt.distanceSurcharge = 0;
        opt.isSelected = true;
        if (i < distList.length) {
          final e = distList[i];
          opt.technicians = [
            ExpertiseTechnicianDistanceEntity(
              id: e.id,
              technician: e.technician,
              distanceString: e.distanceString,
              totalComment: e.totalComment,
              updatedAt: e.updatedAt,
              createdAt: e.createdAt,
            ),
          ];
        } else {
          opt.technicians = [];
        }
        out.add(opt);
      }
    }
    return out;
  }

  void _persistDraftToCartIfAny() {
    if (_didFinalize) return;
    final draft = _buildDraftOptions();
    if (draft.isNotEmpty) {
      delegate?.onTimeDialogV2Confirm(entity: entity, options: draft);
    }
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                _persistDraftToCartIfAny();
                context.router.popForced(false);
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
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        if (didPop) _persistDraftToCartIfAny();
      },
      child: AppBlocBuilder(
        bloc: _bloc,
        builder: (context, _) {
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
                UIServiceSelectTimeContentListV2(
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
      ),
    );
  }

  bool _isUseNowFor(String optionId) {
    final s = _bloc.state;
    final flag = s.multiTimesOfOptions?[optionId] ?? false;

    final dm = s.dateOfOptions?[optionId] ?? const {};
    final hm = s.hourOfOptions?[optionId] ?? const {};
    final mm = s.minuteOfOptions?[optionId] ?? const {};
    if (!(dm.containsKey(0) && hm.containsKey(0) && mm.containsKey(0))) {
      return flag;
    }
    final d = dm[0]!;
    final h = hm[0] ?? 0;
    final m = mm[0] ?? 0;
    final scheduled = DateTime(d.year, d.month, d.day, h, m);
    final now = DateTime.now();
    final sameDay = scheduled.year == now.year &&
        scheduled.month == now.month &&
        scheduled.day == now.day;
    final diff = scheduled.difference(now).inMinutes.abs();
    return flag || (sameDay && diff <= 10);
  }

  Future<void> _onContinueSelectTime(BuildContext context) async {
    final dateOfOptions = _bloc.state.dateOfOptions;
    final hourOfOptions = _bloc.state.hourOfOptions;
    final minuteOfOptions = _bloc.state.minuteOfOptions;
    final multiTimesOfOptions = _bloc.state.multiTimesOfOptions;
    final selectedOptions = _bloc.state.selectedOptions;

    for (final sOpt in (selectedOptions ?? [])) {
      final useNow = _isUseNowFor(sOpt.id);
      final dm = dateOfOptions?[sOpt.id] ?? const {};
      final hm = hourOfOptions?[sOpt.id] ?? const {};
      final mm = minuteOfOptions?[sOpt.id] ?? const {};
      final ok0 = dm.containsKey(0) && hm.containsKey(0) && mm.containsKey(0);
      if (!ok0) {
        ToastUtils.show(context, message: context.pleaseFillAllRequiredFields);
        return;
      }
      final d = dm[0]!;
      final h = hm[0] ?? 0;
      final m = mm[0] ?? 0;
      final scheduled = DateTime(d.year, d.month, d.day, h, m);
      if (!useNow && scheduled.isBefore(DateTime.now())) {
        ToastUtils.show(context,
            message:
                'Thời gian đã qua, vui lòng chọn thời gian trong tương lai.');
        return;
      }
    }

    if (editTimeOnly) {
      _finalizeAndClose(context);
      return;
    }

    final techSeeded = () {
      final techOfOptions = _bloc.state.techOfOptions ?? {};
      for (final s in (selectedOptions ?? [])) {
        final m = techOfOptions[s.id] ?? {};
        final list0 = m[0] ?? const <ExpertiseTechnicianDistanceEntity>[];
        if (list0.isEmpty) return false;
      }
      return true;
    }();

    if (techSeeded) {
      final ok = await _checkAllSelectedAvailability(context);
      if (!ok) return;
      _finalizeAndClose(context);
      return;
    }

    final okDialog = await (CartServiceItemSelectTechnicianDialogV2(
      cartEntity: cartEntity,
      entity: entity,
      bloc: _bloc,
      flowMode: flowMode,
    )..initialize(context: context))
        .show();

    if (okDialog == true) {
      final ok = await _checkAllSelectedAvailability(context);
      if (!ok) return;
      _finalizeAndClose(context);
      if (flowMode == BookingFlowMode.purchase && onPurchaseNavigate != null) {
        onPurchaseNavigate!.call();
      }
    } else if (okDialog == 'add_to_cart') {
      final ok = await _checkAllSelectedAvailability(context);
      if (!ok) return;
      _finalizeAndClose(context);
      if (onAddToCart != null) {
        await onAddToCart!();
      }
    }
  }

  Future<bool> _checkAllSelectedAvailability(BuildContext context) async {
    final s = _bloc.state;
    final selectedOptions = s.selectedOptions ?? [];
    final dateOfOptions = s.dateOfOptions ?? {};
    final hourOfOptions = s.hourOfOptions ?? {};
    final minuteOfOptions = s.minuteOfOptions ?? {};
    final techOfOptions = s.techOfOptions ?? {};

    for (final selected in selectedOptions) {
      final optionId = selected.id;

      final dateMap = dateOfOptions[optionId] ?? const {};
      if (!dateMap.containsKey(0)) {
        ToastUtils.show(context, message: context.pleaseFillAllRequiredFields);
        return false;
      }

      final useNow = _isUseNowFor(optionId);
      final d = dateMap[0]!;
      final h0 = (hourOfOptions[optionId]?[0] ?? 0);
      final m0 = (minuteOfOptions[optionId]?[0] ?? 0);
      final scheduled = DateTime(d.year, d.month, d.day, h0, m0);
      final now = DateTime.now();

      if (!useNow && scheduled.isBefore(now)) {
        ToastUtils.show(context,
            message:
                'Thời gian đã qua, vui lòng chọn thời gian trong tương lai.');
        return false;
      }

      final int sendH = useNow ? now.hour : h0;
      final int sendM = useNow ? now.minute : m0;
      final String serveTime =
          "${sendH.toString().padLeft(2, '0')}:${sendM.toString().padLeft(2, '0')}";
      final DateTime schedule = useNow
          ? DateTime(now.year, now.month, now.day)
          : DateTime(d.year, d.month, d.day);

      final busyMinutes = selected.title;
      final techList = techOfOptions[optionId]?[0] ??
          const <ExpertiseTechnicianDistanceEntity>[];
      if (techList.isEmpty) {
        ToastUtils.show(context, message: 'Vui lòng chọn Kỹ thuật viên.');
        return false;
      }

      for (final e in techList) {
        final c = Completer<(bool ok, String msg)>();
        _bloc.add(CheckAvailabilityEvent(
          technicianId: e.technician.id,
          schedule: schedule,
          serveTime: serveTime,
          busyMinutes: busyMinutes,
          onDone: (ok, msg) => c.complete((ok, msg)),
        ));
        final res = await c.future;
        if (!res.$1) {
          ToastUtils.show(context, message: 'KTV bận: ${res.$2}');
          return false;
        }
      }
    }
    return true;
  }

  void _finalizeAndClose(BuildContext context) {
    _didFinalize = true;
    final s = _bloc.state;
    final List<CartItemOptionEntity> out = [];
    final selectedOptions = s.selectedOptions ?? [];
    final dateOfOptions = s.dateOfOptions ?? {};
    final hourOfOptions = s.hourOfOptions ?? {};
    final minuteOfOptions = s.minuteOfOptions ?? {};
    final surchargeOfOptions = s.surchargeOfOptions ?? {};
    final techOfOptions = s.techOfOptions ?? {};
    for (final selected in selectedOptions) {
      final optionId = selected.id;
      final useNow = _isUseNowFor(optionId);

      final dateMap = dateOfOptions[optionId] ?? const {};
      if (dateMap.isEmpty) return;

      final key = (dateMap.keys.toList()..sort()).first;
      DateTime d = dateMap[key]!;
      int h = (hourOfOptions[optionId]?[key] ?? 0);
      int m = (minuteOfOptions[optionId]?[key] ?? 0);

      if (useNow) {
        final now = DateTime.now();
        d = DateTime(now.year, now.month, now.day);
        h = now.hour;
        m = now.minute;
      }

      final sc = (surchargeOfOptions[optionId]?[key] ?? 0);
      final distList = techOfOptions[optionId]?[key] ??
          const <ExpertiseTechnicianDistanceEntity>[];
      final copies = selected.numOfOption <= 0 ? 1 : selected.numOfOption;

      for (int i = 0; i < copies; i++) {
        final opt = selected.clone();
        opt.uuid = const Uuid().v4();
        opt.date = d;
        opt.time =
            "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}";
        opt.numOfOption = 1;
        opt.timeSurcharge = sc;
        opt.distanceSurcharge = 0;
        opt.technicians = (i < distList.length)
            ? [
                ExpertiseTechnicianDistanceEntity(
                  id: distList[i].id,
                  technician: distList[i].technician,
                  distanceString: distList[i].distanceString,
                  totalComment: distList[i].totalComment,
                  updatedAt: distList[i].updatedAt,
                  createdAt: distList[i].createdAt,
                )
              ]
            : [];
        out.add(opt);
      }
    }

    delegate?.onTimeDialogV2Confirm(entity: entity, options: out);
    context.router.popForced(true);
  }
}

class UIServiceSelectTimeContentListV2 extends StatelessWidget {
  final CartServiceItemEditBloc bloc;
  final CartEntity cartEntity;

  const UIServiceSelectTimeContentListV2({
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
        return UIServiceUpdateTimeWidgetV2(
          bloc: bloc,
          cartEntity: cartEntity,
          entity: selectedOptions!.elementAt(idx),
        );
      },
      itemCount: selectedOptions?.length ?? 0,
    );
  }
}

class UIServiceUpdateTimeWidgetV2 extends StatelessWidget {
  final CartServiceItemEditBloc bloc;
  final CartItemOptionEntity entity;
  final CartEntity cartEntity;

  const UIServiceUpdateTimeWidgetV2({
    super.key,
    required this.bloc,
    required this.cartEntity,
    required this.entity,
  });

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

    final datesOfOption = dateOfOptions?[entity.id] ?? {};
    final hourOfOption = hourOfOptions?[entity.id] ?? {};
    final minuteOfOption = minuteOfOptions?[entity.id] ?? {};
    final surchargeOfOption = surchargeOfOptions?[entity.id] ?? {};
    final useNow = multiTimeOfOptions?[entity.id] ?? false;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Column(
        children: [
          Row(
            children: [
              CustomSwitch(
                value: useNow,
                onChanged: (val) {
                  bloc.add(ToggleMultipleOption(option: entity));
                  if (val) {
                    final now = DateTime.now();
                    final normalized = DateTime(now.year, now.month, now.day);
                    bloc.add(ChangeBookingDateEvent(
                      datetime: normalized,
                      idx: 0,
                      option: entity,
                    ));
                    bloc.add(ChangeBookingHourMinuteEvent(
                      hour: now.hour,
                      minute: now.minute,
                      idx: 0,
                      option: entity,
                      cartEntity: cartEntity,
                    ));
                  }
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
          ],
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
      ),
    );
  }
}
