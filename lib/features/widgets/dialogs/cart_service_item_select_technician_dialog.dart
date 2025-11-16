part of 'dialogs.dart';

enum DistanceCheckResult { ok, unknownUnit, unknownDistance, overLimit }

class TechnicianDistanceGuard {
  static const String _unknown = 'không xác định';

  static ExpertiseTechnicianDistanceEntity? _match(
      TechnicianEntity tech,
      List<dynamic> pool,
      ) {
    final key1 = (tech.expertiseId ?? '').trim();
    final key2 = tech.id.trim();
    for (final it in pool) {
      if (it is ExpertiseTechnicianDistanceEntity) {
        if (it.id == key1 || it.technician.id == key2) return it;
      }
    }
    return null;
  }

  static bool _isUnitUnknown(String? unit) {
    if (unit == null) return true;
    final n = unit.trim().toLowerCase();
    return n.isEmpty || n == _unknown || n.replaceAll(' ', '') == 'khongxacdinh';
  }

  static double? _parseKm(String? s) {
    if (s == null) return null;
    final raw = s.trim().toLowerCase();
    if (raw.isEmpty || raw == _unknown) return null;
    final n = raw.replaceAll('km', '').trim().replaceAll(',', '.');
    return double.tryParse(n);
  }

  static DistanceCheckResult checkForTech(
      TechnicianEntity tech,
      List<dynamic> pool, {
        double maxKm = 10.0,
      }) {
    final item = _match(tech, pool);
    if (item == null) return DistanceCheckResult.unknownDistance;
    if (_isUnitUnknown(item.unit)) return DistanceCheckResult.unknownUnit;
    final km = _parseKm(item.distanceString);
    if (km == null) return DistanceCheckResult.unknownDistance;
    if (km > maxKm) return DistanceCheckResult.overLimit;
    return DistanceCheckResult.ok;
  }

  static void showErrorToast(BuildContext context, DistanceCheckResult r) {
    switch (r) {
      case DistanceCheckResult.unknownUnit:
        ToastUtils.show(context, message: 'Kỹ Thuật Viên này hiện chưa bật định vị, vui lòng chọn Kỹ Thuật Viên khác.');
        break;
      case DistanceCheckResult.unknownDistance:
        ToastUtils.show(context, message: 'Vui lòng chọn Kỹ thuật viên khác (khoảng cách không xác định).');
        break;
      case DistanceCheckResult.overLimit:
        ToastUtils.show(context, message: 'Vui lòng chọn Kỹ thuật viên khác (khoảng cách > 10km).');
        break;
      case DistanceCheckResult.ok:
        break;
    }
  }
}

mixin CartServiceItemSelectTechnicianDialogDelegate {
  void onConfirm({
    required List<TechnicianEntity> technicians,
  });
}

String? resolveDistanceStringFromBloc(
    TechnicianEntity tech,
    List<dynamic> technicians,
    ) {
  final key1 = (tech.expertiseId ?? '').trim();
  final key2 = (tech.id).trim();
  LogUtils.d("[resolveDistanceStringFromBloc] techId=$key2, expertiseId=$key1, poolSize=${technicians.length}");
  for (final item in technicians) {
    if (item is ExpertiseTechnicianDistanceEntity) {
      if (item.id == key1 || item.technician.id == key2) {
        final raw = item.distanceString.trim();
        final normalized = (raw.isEmpty || raw == 'Không xác định') ? null : raw;
        LogUtils.d("[resolveDistanceStringFromBloc] MATCH -> distRaw='$raw', distNormalized=${normalized ?? 'null'} (expertiseItemId=${item.id}, technicianId=${item.technician.id})");
        return normalized;
      }
    }
  }
  LogUtils.d("[resolveDistanceStringFromBloc] NO MATCH for techId=$key2 / expId=$key1");
  return null;
}

double? resolveDistanceKmFromBloc(
    TechnicianEntity tech,
    List<dynamic> technicians,
    ) {
  final s = resolveDistanceStringFromBloc(tech, technicians);
  if (s == null) {
    LogUtils.d("[resolveDistanceKmFromBloc] distString=null -> km=null (techId=${tech.id}, expId=${tech.expertiseId})");
    return null;
  }
  final n = s.toLowerCase().replaceAll('km', '').trim().replaceAll(',', '.');
  final km = double.tryParse(n);
  LogUtils.d("[resolveDistanceKmFromBloc] distString=$s -> km=${km?.toStringAsFixed(3) ?? 'null'} (techId=${tech.id}, expId=${tech.expertiseId})");
  return km;
}

class CartServiceItemSelectTechnicianDialog extends BaseDialog {
  late CartServiceItemEditBloc _bloc;
  CartServiceItemSelectTechnicianDialogDelegate? delegate;
  TechnicianSelectController? controller;
  final CartItemOptionEntity entity;
  final int idx;
  final int limited;
  final CartEntity cartEntity;

  CartServiceItemSelectTechnicianDialog({
    required this.entity,
    required this.idx,
    required this.limited,
    required this.cartEntity,
  }) {
    controller = TechnicianSelectController();
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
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

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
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
                LogUtils.d("[TechV1.header] close pressed -> pop(false)");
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
        return Column(
          children: [
            SizedBox(height: UISizes.height.h16),
            UICartServiceTechniciansWidget(
              entity: entity,
              idx: idx,
              bloc: _bloc,
              limited: limited,
              controller: controller,
              cartEntity: cartEntity,
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.square.r16),
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: UIFullFillButton(
                onPressed: () {
                  final selected = controller?.entities ?? [];
                  final allTechnicians = _bloc.state.technicians;
                  final need = (limited <= 0) ? 1 : limited;
                  LogUtils.d("[TechV1.confirm] need=$need selected=${selected.length}");
                  if (selected.length < need) {
                    ToastUtils.show(context, message: 'Vui lòng chọn đủ số Kỹ thuật viên cho từng dịch vụ.');
                    LogUtils.d("[TechV1.confirm] ABORT: not enough selected");
                    return;
                  }
                  for (final t in selected) {
                    final r = TechnicianDistanceGuard.checkForTech(t, allTechnicians, maxKm: 10.0);
                    LogUtils.d("[TechV1.confirm] tech=${t.id} result=$r");
                    if (r != DistanceCheckResult.ok) {
                      TechnicianDistanceGuard.showErrorToast(context, r);
                      return;
                    }
                  }
                  final mapped = _mapSelectedToDistanceEntities(selected, allTechnicians);
                  final numOfOptions = _bloc.state.numOfOptions;
                  final selectedOptions = _bloc.state.selectedOptions;
                  LogUtils.d("[TechV1.confirm] state check numOfOptions=${numOfOptions?.length ?? -1} selectedOptions=${selectedOptions?.length ?? -1}");
                  if (selectedOptions != null && numOfOptions != null) {
                    LogUtils.d("[TechV1.confirm] DISPATCH SelectTechnicianEvent opt=${entity.id} idx=$idx sel=${mapped.length}");
                    _bloc.add(SelectTechnicianEvent(
                      option: entity,
                      idx: idx,
                      entities: mapped,
                    ));
                    context.router.popForced();
                  } else {
                    ToastUtils.show(context, message: context.pleaseSelectAllFields);
                    LogUtils.d("[TechV1.confirm] ABORT: state invalid");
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
        );
      },
    );
  }
}

class TechnicianSelectController extends ValueNotifier<List<TechnicianEntity>> {
  TechnicianSelectController() : super([]);

  void addList(List<TechnicianEntity> entities) {
    LogUtils.d("[TechCtrl.addList] before=${value.length} incoming=${entities.length}");
    for (final e in entities) {
      final key = e.expertiseId ?? e.id;
      if (!value.any((x) => (x.expertiseId ?? x.id) == key)) {
        value.add(e);
        LogUtils.d("[TechCtrl.addList] + ${e.name} ($key)");
      } else {
        LogUtils.d("[TechCtrl.addList] ~dup ${e.name} ($key)");
      }
    }
    LogUtils.d("[TechCtrl.addList] after=${value.length}");
    notifyListeners();
  }

  void add(TechnicianEntity entity) {
    final key = entity.expertiseId ?? entity.id;
    final existed = value.any((x) => (x.expertiseId ?? x.id) == key);
    LogUtils.d("[TechCtrl.add] key=$key existed=$existed before=${value.length}");
    if (!existed) {
      value.add(entity);
      notifyListeners();
      LogUtils.d("[TechCtrl.add] after=${value.length}");
    }
  }

  void remove(TechnicianEntity entity) {
    final key = entity.expertiseId ?? entity.id;
    final before = value.length;
    value.removeWhere((e) => (e.expertiseId ?? e.id) == key);
    notifyListeners();
    LogUtils.d("[TechCtrl.remove] key=$key before=$before after=${value.length}");
  }

  void removeAll() {
    LogUtils.d("[TechCtrl.removeAll] before=${value.length}");
    value = <TechnicianEntity>[];
    notifyListeners();
    LogUtils.d("[TechCtrl.removeAll] after=${value.length}");
  }

  List<TechnicianEntity> get entities => List.from(value);
}

class UICartServiceTechniciansWidget extends StatefulWidget {
  final CartItemOptionEntity entity;
  final int idx;
  final int limited;
  final CartServiceItemEditBloc bloc;
  final TechnicianSelectController? controller;
  final CartEntity cartEntity;
  static const kNumOfTechInFrame = 4;

  const UICartServiceTechniciansWidget({
    super.key,
    required this.bloc,
    required this.entity,
    required this.idx,
    required this.limited,
    this.controller,
    required this.cartEntity,
  });

  @override
  State<UICartServiceTechniciansWidget> createState() => _UICartServiceTechniciansWidgetState();
}

class _UICartServiceTechniciansWidgetState extends State<UICartServiceTechniciansWidget> {
  int _currentDotPosition = 0;
  List<String> selectedIds = [];
  late TechnicianSelectController _controller;
  bool _tapLock = false;

  String _keyOf(TechnicianEntity e) => e.expertiseId ?? e.id;

  List<TechnicianEntity> _mapDistanceToTech(List<ExpertiseTechnicianDistanceEntity> src) {
    return src
        .map((raw) => TechnicianEntity(
      id: raw.technician.id,
      name: raw.technician.name,
      thumbnail: raw.technician.thumbnail,
      expertiseId: raw.id,
      description: raw.technician.description,
      isFavorite: raw.technician.isFavorite,
      images: raw.technician.images,
      averageStar: raw.technician.averageStar,
    ))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TechnicianSelectController();
    final techOfOptions = widget.bloc.state.techOfOptions;
    final Map<int, List<ExpertiseTechnicianDistanceEntity>> techOfOption = techOfOptions?[widget.entity.id] ?? {};
    final List<ExpertiseTechnicianDistanceEntity> techSelected = techOfOption[widget.idx] ?? <ExpertiseTechnicianDistanceEntity>[];
    final mapped = _mapDistanceToTech(techSelected);
    _controller.addList(mapped);
    selectedIds = _controller.entities.map(_keyOf).toList();
    LogUtils.d("[TechGrid.init] preload=${mapped.length} selectedIds=$selectedIds opt=${widget.entity.id} idx=${widget.idx} limited=${widget.limited}");
    _controller.addListener(() {
      final before = List<String>.from(selectedIds);
      selectedIds = _controller.entities.map(_keyOf).toList();
      if (!listEquals(before, selectedIds)) {
        LogUtils.d("[TechGrid.listener] ids: $before -> $selectedIds");
        if (mounted) setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final technicians = context.select<CartServiceItemEditBloc, List<dynamic>>((b) => b.state.technicians);
    final frames = _getNumOfTechnicianFrame(technicians.length);
    final hasTech = technicians.isNotEmpty;
    final effectiveFrames = hasTech ? frames : 1;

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
                    title: context.technicianImplemented,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                  const Spacer(),
                  UIText(
                    title: context.selectedText(context.selected),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w300,
                    titleColor: UIColors.title,
                  ),
                  SizedBox(width: UISizes.width.w12),
                  UIText(
                    title: context.selectedCount(selectedIds.length, widget.limited),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
            ],
          ),
        ),
        Column(
          children: [
            SizedBox(
              height: _getTechnicianViewHeight(technicians.length),
              child: PageView.builder(
                itemCount: effectiveFrames,
                onPageChanged: (newValue) {
                  _currentDotPosition = newValue;
                  setState(() {});
                },
                itemBuilder: (_, int pageIdx) {
                  if (!hasTech) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                        child: UIText(
                          title: 'Hiện chưa có KTV khả dụng gần bạn.',
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w400,
                          titleColor: UIColors.hint,
                        ),
                      ),
                    );
                  }
                  return Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: UISizes.square.r16),
                          _buildTechnicianItem(pageIdx, 0, technicians),
                          SizedBox(width: UISizes.width.w12),
                          _buildTechnicianItem(pageIdx, 1, technicians),
                          SizedBox(width: UISizes.square.r16),
                        ],
                      ),
                      SizedBox(height: UISizes.height.h12),
                      Row(
                        children: [
                          SizedBox(width: UISizes.square.r16),
                          _buildTechnicianItem(pageIdx, 2, technicians),
                          SizedBox(width: UISizes.width.w12),
                          _buildTechnicianItem(pageIdx, 3, technicians),
                          SizedBox(width: UISizes.square.r16),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
            if (frames > 1)
              DotsIndicator(
                dotsCount: frames,
                position: _currentDotPosition,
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
        ),
      ],
    );
  }

  Widget _buildTechnicianItem(
      int idx,
      int frameIdx,
      List<dynamic> entities,
      ) {
    final index = idx * UICartServiceTechniciansWidget.kNumOfTechInFrame + frameIdx;
    if (index >= entities.length) return const SizedBox.shrink();

    final raw = entities[index];

    final TechnicianEntity viewTech = raw is ExpertiseTechnicianDistanceEntity
        ? TechnicianEntity(
      id: raw.technician.id,
      name: raw.technician.name,
      thumbnail: raw.technician.thumbnail,
      expertiseId: raw.id,
      description: raw.technician.description,
      isFavorite: raw.technician.isFavorite,
      images: raw.technician.images,
      averageStar: raw.technician.averageStar,
    )
        : raw as TechnicianEntity;

    final String? distanceStr = raw is ExpertiseTechnicianDistanceEntity
        ? ((raw.distanceString.trim() == 'Không xác định') ? 'Không rõ' : raw.distanceString)
        : null;

    final String itemKey = _keyOf(viewTech);

    return Flexible(
      child: UITechnicianHalfItem(
        entity: viewTech,
        distanceString: distanceStr,
        onDetailPressed: () {},
        onSelectedPressed: (TechnicianEntity tapped) async {
          if (_tapLock) {
            LogUtils.d("[TechItem.tap] IGNORED: tap locked");
            return;
          }
          _tapLock = true;
          Future.delayed(const Duration(milliseconds: 300), () => _tapLock = false);

          final key = _keyOf(tapped);
          LogUtils.d("[TechItem.tap] key=$key currentSelected=$selectedIds limited=${widget.limited}");

          final pool = context.read<CartServiceItemEditBloc>().state.technicians;
          final guard = TechnicianDistanceGuard.checkForTech(tapped, pool, maxKm: 10.0);
          if (guard != DistanceCheckResult.ok) {
            TechnicianDistanceGuard.showErrorToast(context, guard);
            return;
          }

          if (selectedIds.contains(key)) {
            LogUtils.d("[TechItem.tap] UNSELECT key=$key");
            _controller.remove(tapped);
            return;
          }

          final s = context.read<CartServiceItemEditBloc>().state;
          final dMap = s.dateOfOptions?[widget.entity.id] ?? const {};
          final hMap = s.hourOfOptions?[widget.entity.id] ?? const {};
          final mMap = s.minuteOfOptions?[widget.entity.id] ?? const {};
          if (!dMap.containsKey(0) || !hMap.containsKey(0) || !mMap.containsKey(0)) {
            ToastUtils.show(context, message: 'Vui lòng chọn ngày/giờ trước.');
            return;
          }
          final date = dMap[0]!;
          final serveTime = "${(hMap[0] ?? 0).toString().padLeft(2, '0')}:${(mMap[0] ?? 0).toString().padLeft(2, '0')}";

           void _tryAddAfterCheck() {
             // Check for duplicate technician across other items in cart
             final isDuplicate = widget.cartEntity.items.any((otherItem) {
               return otherItem.selectedOptions.any((opt) {
                 return opt.technicians?.any((tech) => tech.technician.id == tapped.id) ?? false;
               });
             });
             if (isDuplicate) {
               ToastUtils.show(context, message: "KTV này đã được chọn cho dịch vụ khác trong đơn hàng");
               return;
             }

             if (selectedIds.length >= widget.limited) {
               if (widget.limited == 1) {
                 final prevKey = selectedIds.first;
                 final prev = _controller.entities.firstWhere(
                       (e) => _keyOf(e) == prevKey,
                   orElse: () => _controller.entities.isNotEmpty ? _controller.entities.first : tapped,
                 );
                 LogUtils.d("[TechItem.tap] REPLACE prevKey=$prevKey -> key=$key");
                 _controller.remove(prev);
                 _controller.add(tapped);
               } else {
                 LogUtils.d("[TechItem.tap] ABORT: limited reached (len=${selectedIds.length})");
               }
             } else {
               LogUtils.d("[TechItem.tap] SELECT key=$key");
               _controller.add(tapped);
             }
           }
          final busyMinutes = widget.entity.title;
          context.read<CartServiceItemEditBloc>().add(
            CheckAvailabilityEvent(
              technicianId: tapped.id,
              schedule: DateTime(date.year, date.month, date.day),
              serveTime: serveTime,
              onDone: (ok, msg) {
                if (!ok) {
                  ToastUtils.show(context, message: 'KTV bận: $msg');
                  return;
                }
                _tryAddAfterCheck();
              },
              busyMinutes: busyMinutes
            ),
          );
        },
        border: Border.all(color: UIColors.packageDot),
        selectedBorder: Border.all(color: UIColors.focusBorder),
        isSelected: selectedIds.contains(itemKey),
        averageStar: raw is ExpertiseTechnicianDistanceEntity ? raw.technician.averageStar : viewTech.averageStar,
        totalComment: raw is ExpertiseTechnicianDistanceEntity ? raw.totalComment : 0,
      ),
    );
  }

  double _getTechnicianViewHeight(int numOfTechnicians) {
    if (numOfTechnicians <= UICartServiceTechniciansWidget.kNumOfTechInFrame / 2) {
      return UISizes.height.h396 / 2;
    }
    return UISizes.height.h396;
  }

  int _getNumOfTechnicianFrame(int numOfTechnicians) {
    return (numOfTechnicians ~/ UICartServiceTechniciansWidget.kNumOfTechInFrame) +
        (numOfTechnicians % UICartServiceTechniciansWidget.kNumOfTechInFrame == 0 ? 0 : 1);
  }
}
