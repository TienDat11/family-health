part of 'dialogs.dart';

mixin CartServiceItemSelectTechnicianDialogDelegate {
  void onConfirm({
    required List<TechnicianEntity> technicians,
  });
}

class CartServiceItemSelectTechnicianDialog extends BaseDialog {
  late CartServiceItemEditBloc _bloc;
  CartServiceItemSelectTechnicianDialogDelegate? delegate;
  TechnicianSelectController? controller;
  final CartItemOptionEntity entity;
  final int idx;
  final int limited;

  CartServiceItemSelectTechnicianDialog({
    required this.entity,
    required this.idx,
    required this.limited,
  }) {
    controller = TechnicianSelectController();
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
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
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.square.r16),
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: UIFullFillButton(
                onPressed: () {
                  final numOfOptions = _bloc.state.numOfOptions;
                  final selectedOptions = _bloc.state.selectedOptions;
                  if (selectedOptions != null && numOfOptions != null) {
                    context.router.popForced();
                    _bloc.add(SelectTechnicianEvent(
                      option: entity,
                      idx: idx,
                      entities: controller?.entities ?? [],
                    ));
                  } else {
                    ToastUtils.show(
                      context,
                      message: context.pleaseSelectAllFields,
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
        );
      },
    );
  }
}

class TechnicianSelectController extends ValueNotifier<List<TechnicianEntity>> {
  TechnicianSelectController() : super([]);

  void addList(List<TechnicianEntity> entities) {
    for (final e in entities) {
      final key = e.expertiseId ?? e.id;
      if (!value.any((x) => (x.expertiseId ?? x.id) == key)) {
        value.add(e);
      }
    }
    notifyListeners();
  }

  void add(TechnicianEntity entity) {
    final key = entity.expertiseId ?? entity.id;
    if (!value.any((x) => (x.expertiseId ?? x.id) == key)) {
      value.add(entity);
      notifyListeners();
    }
  }

  void remove(TechnicianEntity entity) {
    final key = entity.expertiseId ?? entity.id;
    value.removeWhere((e) => (e.expertiseId ?? e.id) == key);
    notifyListeners();
  }

  void removeAll() {
    value = <TechnicianEntity>[];
    notifyListeners();
  }

  List<TechnicianEntity> get entities => List.from(value);
}

class UICartServiceTechniciansWidget extends StatefulWidget {
  final CartItemOptionEntity entity;
  final int idx;
  final int limited;
  final CartServiceItemEditBloc bloc;
  final TechnicianSelectController? controller;
  static const kNumOfTechInFrame = 4;

  const UICartServiceTechniciansWidget({
    super.key,
    required this.bloc,
    required this.entity,
    required this.idx,
    required this.limited,
    this.controller,
  });

  @override
  State<UICartServiceTechniciansWidget> createState() =>
      _UICartServiceTechniciansWidgetState();
}

class _UICartServiceTechniciansWidgetState
    extends State<UICartServiceTechniciansWidget> {
  int _currentDotPosition = 0;
  List<String> selectedIds = [];
  late TechnicianSelectController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TechnicianSelectController();
    final techOfOptions = widget.bloc.state.techOfOptions;
    Map<int, List<TechnicianEntity>> techOfOption =
        techOfOptions?[widget.entity.id] ?? {};
    List<TechnicianEntity> techSelected = techOfOption[widget.idx] ?? [];
    selectedIds.clear();
    _controller.addList(techSelected);
    for (var e in techSelected) {
      selectedIds.add(e.expertiseId ?? e.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final technicians = context.select<CartServiceItemEditBloc, List<dynamic>>(
      (b) => b.state.technicians,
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
                    title: context.selectedText(context.selected),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w300,
                    titleColor: UIColors.title,
                  ),
                  SizedBox(width: UISizes.width.w12),
                  UIText(
                    title: context.selectedCount(
                        selectedIds.length, widget.limited),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              UIText(
                title: context.address35ThaiPhienPhuocNinhHaiChauDaNang,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
                fontStyle: FontStyle.italic,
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
                itemBuilder: (_, int idx) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: UISizes.square.r16),
                          _buildTechnicianItem(idx, 0, technicians),
                          SizedBox(width: UISizes.width.w12),
                          _buildTechnicianItem(idx, 1, technicians),
                          SizedBox(width: UISizes.square.r16),
                        ],
                      ),
                      SizedBox(height: UISizes.height.h12),
                      Row(
                        children: [
                          SizedBox(width: UISizes.square.r16),
                          _buildTechnicianItem(idx, 2, technicians),
                          SizedBox(width: UISizes.width.w12),
                          _buildTechnicianItem(idx, 3, technicians),
                          SizedBox(width: UISizes.square.r16),
                        ],
                      )
                    ],
                  );
                },
                itemCount: _getNumOfTechnicianFrame(technicians.length),
                onPageChanged: (newValue) {
                  _currentDotPosition = newValue;
                  setState(() {});
                },
              ),
            ),
            DotsIndicator(
              dotsCount: _getNumOfTechnicianFrame(technicians.length),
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
        SizedBox(height: UISizes.height.h12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: UIText(
            title: context
                .systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.red500,
            fontStyle: FontStyle.italic,
          ),
        ),
        SizedBox(height: UISizes.height.h8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: UIRichText(
            title: context.additionalChargeFree(
                context.Q7km, context.Q100000VNDPerKm),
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
    List<dynamic> entities,
  ) {
    final index =
        idx * UICartServiceTechniciansWidget.kNumOfTechInFrame + frameIdx;
    if (index >= entities.length) return const SizedBox.shrink();

    final raw = entities[index];

    final TechnicianEntity tech = raw is ExpertiseTechnicianDistanceEntity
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

    final String itemKey = tech.expertiseId ?? tech.id;

    return Flexible(
      child: UITechnicianHalfItem(
        entity: raw,
        distanceString: raw is ExpertiseTechnicianDistanceEntity
            ? ((raw.distanceString?.trim() == 'Không xác định')
                ? 'Không rõ'
                : raw.distanceString)
            : null,
        onDetailPressed: () {},
        onSelectedPressed: (_) {
          if (!selectedIds.contains(itemKey)) {
            if (selectedIds.length >= widget.limited) return;
            _controller.add(tech);
            selectedIds.add(itemKey);
            setState(() {});
          } else {
            _controller.remove(tech);
            selectedIds.removeWhere((id) => id == itemKey);
            setState(() {});
          }
        },
        border: Border.all(color: UIColors.packageDot),
        selectedBorder: Border.all(color: UIColors.focusBorder),
        isSelected: selectedIds.contains(itemKey),
        averageStar: raw is ExpertiseTechnicianDistanceEntity
            ? raw.technician.averageStar
            : tech.averageStar,
        totalComment:
            raw is ExpertiseTechnicianDistanceEntity ? raw.totalComment : 0,
      ),
    );
  }

  double _getTechnicianViewHeight(int numOfTechnicians) {
    if (numOfTechnicians <=
        UICartServiceTechniciansWidget.kNumOfTechInFrame / 2) {
      return UISizes.height.h396 / 2;
    }
    return UISizes.height.h396;
  }

  int _getNumOfTechnicianFrame(int numOfTechnicians) {
    return (numOfTechnicians ~/
            UICartServiceTechniciansWidget.kNumOfTechInFrame) +
        (numOfTechnicians % UICartServiceTechniciansWidget.kNumOfTechInFrame ==
                0
            ? 0
            : 1);
  }
}
