part of 'dialogs.dart';

class _TechSlot {
  final CartItemOptionEntity option;
  final int idx;
  final int limited;
  const _TechSlot(
      {required this.option, required this.idx, required this.limited});
}

class CartServiceItemSelectTechnicianDialogV2 extends BaseDialog {
  final CartEntity cartEntity;
  final CartItemEntity entity;
  final CartServiceItemEditBloc bloc;
  final BookingFlowMode flowMode;
  static const Duration _kUseNowGrace = Duration.zero;
  CartServiceItemSelectTechnicianDialogV2({
    required this.cartEntity,
    required this.entity,
    required this.bloc,
    required this.flowMode,
  });

  late final List<_TechSlot> _slots = _buildSlots();
  int _current = 0;
  final Map<int, TechnicianSelectController> _controllers = {};

  List<_TechSlot> _buildSlots() {
    final selectedOptions =
        bloc.state.selectedOptions ?? const <CartItemOptionEntity>[];
    return selectedOptions
        .map((opt) => _TechSlot(option: opt, idx: 0, limited: opt.numOfOption))
        .toList();
  }

  TechnicianSelectController _controllerFor(int pageIdx) {
    if (_controllers[pageIdx] != null) return _controllers[pageIdx]!;
    final slot = _slots[pageIdx];
    final c = TechnicianSelectController();
    final techOfOptions = bloc.state.techOfOptions ?? {};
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

  @override
  Widget headerBuilder(BuildContext context) {
    if (_slots.isEmpty) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UIText(
            title: context.selectTechnician,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          GestureDetector(
            onTap: () {
              context.router.popForced(false);
            },
            child: SvgPicture.asset(UISvgs.closeSvg),
          ),
        ],
      );
    }

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: UIText(
                title: context.selectTechnician,
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.text,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.router.popForced(false);
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return AppBlocBuilder(
      bloc: bloc,
      builder: (_, __) {
        final slot = _slots[_current];
        final controller = _controllerFor(_current);
        return Column(
          children: [
            SizedBox(height: UISizes.height.h12),
            UICartServiceTechniciansWidget(
              bloc: bloc,
              entity: slot.option,
              idx: slot.idx,
              limited: slot.limited,
              controller: controller,
              cartEntity: cartEntity,
            ),
            SizedBox(height: UISizes.height.h16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: Row(
                children: [
                  Expanded(
                    child: ((_current == _slots.length - 1) &&
                        flowMode == BookingFlowMode.addToCart)
                        ? UIFullFillButton(
                      onPressed: () async {
                        final applied = await _applyCurrent(context);
                        if (!applied) return;
                        bool enough(CartServiceItemEditState s) {
                          final selectedOptions = s.selectedOptions ??
                              const <CartItemOptionEntity>[];
                          final techOfOptions = s.techOfOptions ??
                              const <String,
                                  Map<
                                      int,
                                      List<
                                          ExpertiseTechnicianDistanceEntity>>>{};
                          for (final opt in selectedOptions) {
                            final m = techOfOptions[opt.id] ??
                                const <int,
                                    List<
                                        ExpertiseTechnicianDistanceEntity>>{};
                            final total = m.values.fold<int>(0,
                                    (sum, list) => sum + (list?.length ?? 0));
                            if (total != opt.numOfOption) return false;
                          }
                          return true;
                        }

                        if (!enough(bloc.state)) {
                          ToastUtils.show(
                            context,
                            message: context
                                .pleaseSelectEnoughTechniciansForServices,
                          );
                          return;
                        }
                        context.router.popForced('add_to_cart');
                      },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: UISizes.square.r18,
                            height: UISizes.square.r18,
                            child: SvgPicture.asset(
                              UISvgs.cartSvg,
                              color: UIColors.white,
                            ),
                          ),
                          SizedBox(width: UISizes.width.w8),
                          UIText(
                            title: context.addToCartItem,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                    )
                        : UIFullFillButton(
                      onPressed: () async {
                        final isLast = (_current == _slots.length - 1);
                        final applied = await _applyCurrent(context);
                        if (!applied) return;
                        if (isLast) {
                          await _finish(context);
                        } else {
                          _goto(context, _current + 1);
                        }
                      },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(
                        title: (_current == _slots.length - 1)
                            ? context.confirm
                            : context.continuation,
                        titleColor: UIColors.white,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _goto(BuildContext context, int page) {
    _current = page;
    (context as Element).markNeedsBuild();
  }

  List<ExpertiseTechnicianDistanceEntity> _mapSelectedToDistanceEntities(
      List<TechnicianEntity> selected,
      List<dynamic> pool,
      ) {
    final res = <ExpertiseTechnicianDistanceEntity>[];
    for (final t in selected) {
      final key1 = (t.expertiseId ?? '').trim();
      final key2 = t.id.trim();
      for (final item in pool) {
        if (item is ExpertiseTechnicianDistanceEntity) {
          if (item.id == key1 || item.technician.id == key2) {
            res.add(item);
            break;
          }
        }
      }
    }
    return res;
  }

  Future<bool> _applyCurrent(BuildContext context) async {
    final slot = _slots[_current];
    final selectedUi = _controllerFor(_current).entities;
    final need = (slot.limited <= 0) ? 1 : slot.limited;

    final pool = bloc.state.technicians;

    for (final tech in selectedUi) {
      final r = TechnicianDistanceGuard.checkForTech(tech, pool, maxKm: 10.0);
      if (r != DistanceCheckResult.ok) {
        TechnicianDistanceGuard.showErrorToast(context, r);
        return false;
      }
    }

    final selected = _mapSelectedToDistanceEntities(selectedUi, pool);

    if (selected.length != need) {
      ToastUtils.show(
        context,
        message: (need == 1)
            ? context.pleaseSelectOneTechnician
            : context.pleaseSelectEnoughTechnicians(need),
      );
      return false;
    }

    final beforeMap = bloc.state.techOfOptions?[slot.option.id] ??
        const <int, List<ExpertiseTechnicianDistanceEntity>>{};
    final beforeLen =
        (beforeMap[slot.idx] ?? const <ExpertiseTechnicianDistanceEntity>[])
            .length;

    bloc.add(SelectTechnicianEvent(
      option: slot.option,
      idx: slot.idx,
      entities: selected,
    ));

    try {
      await bloc.stream.firstWhere((s) {
        final m = s.techOfOptions?[slot.option.id] ??
            const <int, List<ExpertiseTechnicianDistanceEntity>>{};
        final cur =
            (m[slot.idx] ?? const <ExpertiseTechnicianDistanceEntity>[]).length;
        return cur == selected.length && cur != beforeLen;
      }).timeout(const Duration(milliseconds: 500));
      return true;
    } catch (_) {
      return true;
    }
  }

  Future<void> _finish(BuildContext context) async {
    bool enough(CartServiceItemEditState s) {
      final selectedOptions =
          s.selectedOptions ?? const <CartItemOptionEntity>[];
      final techOfOptions = s.techOfOptions ??
          const <String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>{};
      for (final opt in selectedOptions) {
        final m = techOfOptions[opt.id] ??
            const <int, List<ExpertiseTechnicianDistanceEntity>>{};
        final total =
        m.values.fold<int>(0, (sum, list) => sum + (list?.length ?? 0));
        if (total != opt.numOfOption) return false;
      }
      return true;
    }

    if (!enough(bloc.state)) {
      try {
        await bloc.stream
            .firstWhere((s) => enough(s) == true)
            .timeout(const Duration(milliseconds: 500));
      } catch (_) {}
    }

    final s1 = bloc.state;
    final selectedOptions = s1.selectedOptions ?? [];
    final techOfOptions = s1.techOfOptions ?? {};
    for (final opt in selectedOptions) {
      final m = techOfOptions[opt.id] ?? {};
      final total =
      m.values.fold<int>(0, (sum, list) => sum + (list?.length ?? 0));
      if (total != opt.numOfOption) {
        ToastUtils.show(
          context,
          message: context.pleaseSelectEnoughTechniciansForServices,
        );
        return;
      }
    }

    final availabilityOk = await _checkSelectedAvailability(context);
    if (!availabilityOk) {
      return;
    }

    context.router.popForced(true);
  }

  bool _isUseNowFor(String optionId) {
    final s = bloc.state;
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

  Future<bool> _checkSelectedAvailability(BuildContext context) async {
    final s = bloc.state;
    final selectedOptions = s.selectedOptions ?? const <CartItemOptionEntity>[];
    final dateOfOptions =
        s.dateOfOptions ?? const <String, Map<int, DateTime>>{};
    final hourOfOptions = s.hourOfOptions ?? const <String, Map<int, int>>{};
    final minuteOfOptions =
        s.minuteOfOptions ?? const <String, Map<int, int>>{};
    final techOfOptions = s.techOfOptions ??
        const <String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>{};
    final checkedCombos = <String>{};

    for (final selected in selectedOptions) {
      final optionId = selected.id;
      final dateMap = dateOfOptions[optionId] ?? const <int, DateTime>{};
      if (!dateMap.containsKey(0)) {
        ToastUtils.show(context, message: context.timeNotSelected);
        return false;
      }
      final useNow = _isUseNowFor(optionId);
      final d = dateMap[0]!;
      final h0 = (hourOfOptions[optionId]?[0] ?? 0);
      final m0 = (minuteOfOptions[optionId]?[0] ?? 0);

      final now = DateTime.now();
      final scheduledCandidate =
      DateTime(d.year, d.month, d.day, h0, m0);

      // ❗ Chỉ check "thời gian quá khứ" khi KHÔNG dùng useNow
      if (!useNow) {
        final threshold = now.subtract(const Duration(minutes: 5));
        if (scheduledCandidate.isBefore(threshold)) {
          ToastUtils.show(context, message: context.timeTooFarMessage);
          return false;
        }
      }

      final bufferedNow = useNow ? now.add(_kUseNowGrace) : now;
      final int sendH = useNow ? bufferedNow.hour : h0;
      final int sendM = useNow ? bufferedNow.minute : m0;
      final String serveTime =
          '${sendH.toString().padLeft(2, '0')}:${sendM.toString().padLeft(2, '0')}';
      final DateTime schedule = useNow
          ? DateTime(bufferedNow.year, bufferedNow.month, bufferedNow.day)
          : DateTime(d.year, d.month, d.day);
      final busyMinutes = selected.title;

      final techMap = techOfOptions[optionId] ??
          const <int, List<ExpertiseTechnicianDistanceEntity>>{};
      for (final entry in techMap.entries) {
        final techList =
            entry.value ?? const <ExpertiseTechnicianDistanceEntity>[];
        for (final tech in techList) {
          final comboKey =
              '${tech.technician.id}|${schedule.millisecondsSinceEpoch}|$serveTime';
          if (!checkedCombos.add(comboKey)) continue;
          final completer = Completer<(bool ok, String msg)>();
          bloc.add(CheckAvailabilityEvent(
            technicianId: tech.technician.id,
            schedule: schedule,
            serveTime: serveTime,
            busyMinutes: busyMinutes,
            onDone: (ok, msg) => completer.complete((ok, msg)),
          ));
          final res = await completer.future;
          if (!res.$1) {
            ToastUtils.show(context, message: 'KTV bận: ${res.$2}');
            return false;
          }
        }
      }
    }
    return true;
  }
}
