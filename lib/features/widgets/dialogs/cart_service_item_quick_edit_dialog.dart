part of 'dialogs.dart';

typedef CartApplyFn = void Function(
    CartItemEntity entity, List<CartItemOptionEntity> options);

class CartServiceItemQuickEditDialog extends BaseDialog {
  final CartEntity cartEntity;
  final CartItemEntity entity;
  final double? initialLat;
  final double? initialLon;
  final CartApplyFn? onApply;

  late final CartServiceItemEditBloc _bloc;
  late final PaymentBloc _paymentBloc;

  CartServiceItemQuickEditDialog({
    required this.cartEntity,
    required this.entity,
    this.initialLat,
    this.initialLon,
    this.onApply,
  }) {
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
    _paymentBloc = featureLocator.get<PaymentBloc>();

    final Map<String, int> numOfOptions = {};
    final Map<String, bool> multiTimesOfOptions = {};
    final List<CartItemOptionEntity> options = [];

    final prevMulti = _bloc.state.multiTimesOfOptions ?? const <String, bool>{};

    for (final opt in entity.selectedOptions) {
      final cloned = opt.clone();
      numOfOptions[cloned.id] = (numOfOptions[cloned.id] ?? 0) +
          (cloned.numOfOption == 0 ? 1 : cloned.numOfOption);
      final i = options.indexWhere((e) => e.id == cloned.id);
      if (i != -1) {
        options[i].numOfOption += 1;
      } else {
        options.add(cloned);
      }
      multiTimesOfOptions[cloned.id] = prevMulti.containsKey(cloned.id)
          ? prevMulti[cloned.id]!
          : (opt.date == null || opt.time == null);
    }

    final hourOfOptions = <String, Map<int, int>>{};
    final minuteOfOptions = <String, Map<int, int>>{};
    final dateOfOptions = <String, Map<int, DateTime>>{};
    final techOfOptions =
        <String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>{};

    for (final opt in entity.selectedOptions) {
      final id = opt.id;

      final h = <int, int>{};
      final m = <int, int>{};
      if (opt.time != null) {
        final parts = opt.time!.split(':');
        h[0] = int.tryParse(parts[0]) ?? 0;
        m[0] = int.tryParse(parts[1]) ?? 0;
      }
      hourOfOptions[id] = h;
      minuteOfOptions[id] = m;

      final d = <int, DateTime>{};
      if (opt.date != null) d[0] = opt.date!;
      dateOfOptions[id] = d;

      final t = <int, List<ExpertiseTechnicianDistanceEntity>>{};
      if ((opt.technicians ?? []).isNotEmpty)
        t[0] = List.from(opt.technicians!);
      techOfOptions[id] = t;
    }

    _bloc.add(CartServiceItemClearEvent());
    _bloc.add(OnCartItemEditEvent(
      selectedOptions: options,
      numOfOptions: numOfOptions,
      minuteOfOptions: minuteOfOptions,
      hourOfOptions: hourOfOptions,
      dateOfOptions: dateOfOptions,
      multiTimesOfOptions: multiTimesOfOptions,
      techOfOptions: techOfOptions,
    ));

    _bloc.add(OnInitializeEvent(
      packageServiceId: entity.id,
      currentLat: initialLat ?? _paymentBloc.state.currentLat,
      currentLon: initialLon ?? _paymentBloc.state.currentLon,
    ));

    _bloc.add(ResolveLocationEvent(
      currentLat: initialLat ?? _paymentBloc.state.currentLat,
      currentLon: initialLon ?? _paymentBloc.state.currentLon,
    ));
  }

  List<_TechSlot> get _slots {
    final selected =
        _bloc.state.selectedOptions ?? const <CartItemOptionEntity>[];
    return selected
        .map((o) => _TechSlot(option: o, idx: 0, limited: o.numOfOption))
        .toList();
  }

  final Map<int, TechnicianSelectController> _controllers = {};
  int _current = 0;
  bool _didFinalize = false;

  TechnicianSelectController _controllerFor(int pageIdx) {
    if (_controllers[pageIdx] != null) return _controllers[pageIdx]!;
    final slot = _slots[pageIdx];
    final c = TechnicianSelectController();
    final techOfOptions = _bloc.state.techOfOptions ?? {};
    final list = (techOfOptions[slot.option.id] ?? {})[slot.idx] ??
        const <ExpertiseTechnicianDistanceEntity>[];
    final mapped = list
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
    c.addList(mapped);
    _controllers[pageIdx] = c;
    return c;
  }

  bool _isUseNowFor(String optionId) {
    final s = _bloc.state;
    final flag = s.multiTimesOfOptions?[optionId] ?? false;
    final dm = s.dateOfOptions?[optionId] ?? const {};
    final hm = s.hourOfOptions?[optionId] ?? const {};
    final mm = s.minuteOfOptions?[optionId] ?? const {};
    if (!(dm.containsKey(0) && hm.containsKey(0) && mm.containsKey(0)))
      return flag;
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
              onTap: () => context.router.popForced(false),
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
      builder: (_, __) {
        if (_current >= _slots.length)
          _current = _slots.isEmpty ? 0 : _slots.length - 1;
        final slot = _slots.isEmpty ? null : _slots[_current];
        final controller = (_slots.isEmpty)
            ? TechnicianSelectController()
            : _controllerFor(_current);

        final hasTech = _bloc.state.technicians.isNotEmpty;
        final isTechLoading = (_bloc.state.isInitialLoading == true ||
                _bloc.state.isLoading == true) &&
            !hasTech;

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
              SizedBox(height: UISizes.height.h16),
              if (slot != null) ...[
                if (isTechLoading)
                  const _TechniciansSkeletonGrid()
                else if (!hasTech)
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                    child: UIText(
                      title: 'Không tìm thấy KTV gần bạn.',
                      titleColor: UIColors.hint,
                      titleSize: UISizes.font.sp13,
                      fontStyle: FontStyle.italic,
                    ),
                  )
                else
                  UICartServiceTechniciansWidget(
                    bloc: _bloc,
                    entity: slot.option,
                    idx: slot.idx,
                    limited: slot.limited,
                    controller: controller,
                  ),
              ],
              SizedBox(height: UISizes.height.h16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                child: Row(
                  children: [
                    Expanded(
                      child: UIFullFillButton(
                        onPressed: () async {
                          if (_slots.isEmpty) return;
                          final applied = await _applyCurrent(context);
                          if (!applied) return;
                          final isLast = (_current == _slots.length - 1);
                          if (isLast) {
                            final ok =
                                await _checkAllSelectedAvailability(context);
                            if (!ok) return;
                            _finalizeAndClose(context);
                          } else {
                            _current += 1;
                            (context as Element).markNeedsBuild();
                          }
                        },
                        isFullWidth: true,
                        backgroundColor: UIColors.primary,
                        child: UIText(
                          title: (_current == _slots.length - 1)
                              ? context.confirm
                              : context.continuation,
                          titleColor: UIColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<bool> _applyCurrent(BuildContext context) async {
    final slot = _slots[_current];
    final selectedUi = _controllerFor(_current).entities;
    final need = (slot.limited <= 0) ? 1 : slot.limited;

    final s = _bloc.state;
    final dm = s.dateOfOptions?[slot.option.id] ?? const {};
    final hm = s.hourOfOptions?[slot.option.id] ?? const {};
    final mm = s.minuteOfOptions?[slot.option.id] ?? const {};
    if (!(dm.containsKey(0) && hm.containsKey(0) && mm.containsKey(0))) {
      ToastUtils.show(context, message: context.pleaseFillAllRequiredFields);
      return false;
    }

    final d = dm[0]!;
    final h = hm[0] ?? 0;
    final m = mm[0] ?? 0;
    final useNow = _isUseNowFor(slot.option.id);
    final now = DateTime.now();
    final scheduled = DateTime(d.year, d.month, d.day, h, m);
    final threshold = useNow ? now.subtract(Constants.kUseNowGrace) : now;
    if (scheduled.isBefore(threshold)) {
      ToastUtils.show(context,
          message:
              'Thời gian đã qua, vui lòng chọn thời gian trong tương lai.');
      return false;
    }

    final pool = s.technicians;
    for (final tech in selectedUi) {
      final r = TechnicianDistanceGuard.checkForTech(tech, pool, maxKm: 10.0);
      if (r != DistanceCheckResult.ok) {
        TechnicianDistanceGuard.showErrorToast(context, r);
        return false;
      }
    }

    final mapped = _mapSelectedToDistanceEntities(selectedUi, pool);
    if (mapped.length != need) {
      ToastUtils.show(
        context,
        message: need == 1
            ? 'Vui lòng chọn 1 Kỹ thuật viên.'
            : 'Vui lòng chọn đủ $need Kỹ thuật viên.',
      );
      return false;
    }

    final beforeMap = _bloc.state.techOfOptions?[slot.option.id] ??
        const <int, List<ExpertiseTechnicianDistanceEntity>>{};
    final beforeLen =
        (beforeMap[slot.idx] ?? const <ExpertiseTechnicianDistanceEntity>[])
            .length;

    _bloc.add(SelectTechnicianEvent(
        option: slot.option, idx: slot.idx, entities: mapped));

    try {
      await _bloc.stream.firstWhere((st) {
        final m = st.techOfOptions?[slot.option.id] ??
            const <int, List<ExpertiseTechnicianDistanceEntity>>{};
        final cur =
            (m[slot.idx] ?? const <ExpertiseTechnicianDistanceEntity>[]).length;
        return cur == mapped.length && cur != beforeLen;
      }).timeout(const Duration(milliseconds: 500));
      return true;
    } catch (_) {
      return true;
    }
  }

  List<ExpertiseTechnicianDistanceEntity> _mapSelectedToDistanceEntities(
      List<TechnicianEntity> selected, List<dynamic> pool) {
    final out = <ExpertiseTechnicianDistanceEntity>[];
    for (final t in selected) {
      final key1 = (t.expertiseId ?? '').trim();
      final key2 = t.id.trim();
      for (final it in pool) {
        if (it is ExpertiseTechnicianDistanceEntity) {
          if (it.id == key1 || it.technician.id == key2) {
            out.add(it);
            break;
          }
        }
      }
    }
    return out;
  }

  Future<bool> _checkAllSelectedAvailability(BuildContext context) async {
    final s = _bloc.state;
    final selectedOptions = s.selectedOptions ?? [];
    final dateOfOptions = s.dateOfOptions ?? {};
    final hourOfOptions = s.hourOfOptions ?? {};
    final minuteOfOptions = s.minuteOfOptions ?? {};
    final techOfOptions = s.techOfOptions ?? {};

    for (final selected in selectedOptions) {
      final id = selected.id;
      final dm = dateOfOptions[id] ?? const {};
      if (!dm.containsKey(0)) {
        ToastUtils.show(context, message: context.pleaseFillAllRequiredFields);
        return false;
      }

      final d = dm[0]!;
      final h = (hourOfOptions[id]?[0] ?? 0);
      final m = (minuteOfOptions[id]?[0] ?? 0);
      final useNow = _isUseNowFor(id);
      final scheduled = DateTime(d.year, d.month, d.day, h, m);
      final now = DateTime.now();
      final threshold = useNow ? now.subtract(Constants.kUseNowGrace) : now;
      if (scheduled.isBefore(threshold)) {
        ToastUtils.show(context,
            message:
                'Thời gian đã qua, vui lòng chọn thời gian trong tương lai.');
        return false;
      }
      final bufferedNow = useNow ? now.add(Constants.kUseNowGrace) : now;
      final sendH = useNow ? bufferedNow.hour : h;
      final sendM = useNow ? bufferedNow.minute : m;
      final serveTime =
          "${sendH.toString().padLeft(2, '0')}:${sendM.toString().padLeft(2, '0')}";
      final schedule = useNow
          ? DateTime(bufferedNow.year, bufferedNow.month, bufferedNow.day)
          : DateTime(d.year, d.month, d.day);

      final busyMinutes = selected.title;

      final techs =
          techOfOptions[id]?[0] ?? const <ExpertiseTechnicianDistanceEntity>[];
      if (techs.isEmpty) {
        ToastUtils.show(context, message: 'Vui lòng chọn Kỹ thuật viên.');
        return false;
      }

      for (final e in techs) {
        final c = Completer<(bool, String)>();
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

    final out = <CartItemOptionEntity>[];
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
        final now = DateTime.now().add(Constants.kUseNowGrace);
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

    if (onApply != null) onApply!(entity, out);
    context.router.popForced(true);
  }
}

class _TechniciansSkeletonGrid extends StatelessWidget {
  const _TechniciansSkeletonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontal = UISizes.width.w16;
    final spacing = UISizes.width.w12;
    final cardRadius = UISizes.square.r12;
    final imgRadius = UISizes.square.r10;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal),
      child: LayoutBuilder(
        builder: (ctx, cons) {
          final totalW = cons.maxWidth;
          final itemW = (totalW - spacing) / 2;
          final imgH = UISizes.height.h92;
          final lineH = UISizes.height.h10;
          final gap = UISizes.height.h8;
          final cardH = imgH + gap + lineH + gap + lineH + UISizes.height.h18;

          return GridView.builder(
            itemCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
              mainAxisExtent: cardH,
            ),
            itemBuilder: (_, __) {
              return Container(
                padding: EdgeInsets.all(UISizes.square.r8),
                decoration: BoxDecoration(
                  color: UIColors.white,
                  borderRadius: BorderRadius.circular(cardRadius),
                  border: Border.all(color: UIColors.enableBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ảnh
                    LoadingSkeleton(
                      height: imgH,
                      width: itemW - UISizes.square.r16,
                      borderRadius: imgRadius,
                    ),
                    SizedBox(height: gap),
                    // tên
                    LoadingSkeleton(
                      height: lineH,
                      width: itemW * 0.6,
                      borderRadius: UISizes.square.r6,
                    ),
                    SizedBox(height: gap / 2),
                    // hàng distance + rating
                    Row(
                      children: [
                        LoadingSkeleton(
                          height: lineH,
                          width: UISizes.width.w40,
                          borderRadius: UISizes.square.r6,
                        ),
                        const Spacer(),
                        LoadingSkeleton(
                          height: lineH,
                          width: UISizes.width.w36,
                          borderRadius: UISizes.square.r6,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
