part of 'dialogs.dart';

typedef UnselectOptionCallback = void Function(PackageServiceOptionEntity);
typedef SelectOptionCallback = void Function(PackageServiceOptionEntity);
typedef IncreaseOptionCallback = void Function(PackageServiceOptionEntity, int);
typedef DecreaseOptionCallback = void Function(PackageServiceOptionEntity, int);

mixin CartServiceItemSelectPackageDialogDelegate {
  void onConfirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> selectedOptions,
    required Map<String, int> numOfOptions,
  });
}

class CartServiceItemSelectPackageDialog extends BaseDialog {
  late CartServiceItemEditBloc _bloc;
  late CartServiceItemSelectPackageDialogDelegate? delegate;

  CartServiceItemSelectPackageDialog({
    required this.entity,
    this.limitToOne = false,
  }) {
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
    _bloc.add(CartServiceItemClearEvent());
    _bloc.add(OnInitializeEvent(packageServiceId: entity.id));
  }

  final bool limitToOne;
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
                _bloc.add(CartServiceItemClearEvent());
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
    return AppBlocBuilder(
      bloc: _bloc,
      builder: (context, isLoading) {
        return ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            SizedBox(height: UISizes.height.h16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: BlocSelector<CartServiceItemEditBloc,
                  CartServiceItemEditState, List<CartItemOptionEntity>?>(
                selector: (state) => state.selectedOptions,
                builder: (ctx, selectedOptions) {
                  final packageServiceEntity = ctx.select<
                      CartServiceItemEditBloc,
                      PackageServiceEntity?>((b) => b.state.entity);
                  final numOfOptions =
                      ctx.select<CartServiceItemEditBloc, Map<String, int>?>(
                          (b) => b.state.numOfOptions);

                  if (packageServiceEntity != null &&
                      packageServiceEntity.options.isNotEmpty &&
                      (selectedOptions == null || selectedOptions.isEmpty)) {
                    final first = packageServiceEntity.options.first;
                    _bloc.add(SelectPackageOption(option: first));
                    _bloc.add(PackageOptionAmountChanged(
                        option: first, numOfOption: limitToOne ? 1 : 1));
                  }

                  return UsingServiceOptionsWidget(
                    limitToOne: limitToOne,
                    selectedOptions: selectedOptions ?? [],
                    numOfOptions: numOfOptions ?? {},
                    packageServiceEntity: packageServiceEntity,
                    entity: entity,
                    onSelected: (option) {
                      if (limitToOne) {
                        final opts = packageServiceEntity?.options ??
                            const <PackageServiceOptionEntity>[];
                        final current = _bloc.state.selectedOptions ??
                            const <CartItemOptionEntity>[];
                        for (final s in current) {
                          if (s.id != option.id) {
                            final found = opts.firstWhere((o) => o.id == s.id,
                                orElse: () => option);
                            _bloc.add(UnselectPackageOption(option: found));
                            _bloc.add(PackageOptionAmountChanged(
                                option: found, numOfOption: 0));
                          }
                        }
                        _bloc.add(SelectPackageOption(option: option));
                        _bloc.add(PackageOptionAmountChanged(
                            option: option, numOfOption: 1));
                      } else {
                        _bloc.add(SelectPackageOption(option: option));
                        final cur =
                            (_bloc.state.numOfOptions ?? const {})[option.id] ??
                                0;
                        _bloc.add(PackageOptionAmountChanged(
                            option: option, numOfOption: cur > 0 ? cur : 1));
                      }
                    },
                    onUnselected: (option) {
                      _bloc.add(UnselectPackageOption(option: option));
                      _bloc.add(PackageOptionAmountChanged(
                          option: option, numOfOption: 0));
                    },
                    onIncrease: (option, newValue) {
                      if (limitToOne) {
                        final v = newValue > 1 ? 1 : newValue;
                        _bloc.add(PackageOptionAmountChanged(
                            option: option, numOfOption: v));
                        if (v == 1) {
                          final opts = _bloc.state.entity?.options ??
                              const <PackageServiceOptionEntity>[];
                          final current = _bloc.state.selectedOptions ??
                              const <CartItemOptionEntity>[];
                          for (final s in current) {
                            if (s.id != option.id) {
                              final found = opts.firstWhere((o) => o.id == s.id,
                                  orElse: () => option);
                              _bloc.add(UnselectPackageOption(option: found));
                              _bloc.add(PackageOptionAmountChanged(
                                  option: found, numOfOption: 0));
                            }
                          }
                          _bloc.add(SelectPackageOption(option: option));
                        }
                      } else {
                        _bloc.add(PackageOptionAmountChanged(
                            option: option, numOfOption: newValue));
                      }
                    },
                    onDecrease: (option, newValue) {
                      if (limitToOne) {
                        final v = newValue < 0 ? 0 : newValue;
                        _bloc.add(PackageOptionAmountChanged(
                            option: option, numOfOption: v));
                        if (v == 0) {
                          _bloc.add(UnselectPackageOption(option: option));
                        }
                      } else {
                        final v = newValue < 0 ? 0 : newValue;
                        _bloc.add(PackageOptionAmountChanged(
                            option: option, numOfOption: v));
                        if (v == 0) {
                          _bloc.add(UnselectPackageOption(option: option));
                        }
                      }
                    },
                  );
                },
              ),
            ),
            SizedBox(height: UISizes.height.h28),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: UIFullFillButton(
                onPressed: () {
                  final no = _bloc.state.numOfOptions;
                  final so = _bloc.state.selectedOptions;
                  if (so != null && no != null && so.isNotEmpty) {
                    if (limitToOne) {
                      final only = so.first;
                      final opts = _bloc.state.entity?.options ??
                          const <PackageServiceOptionEntity>[];
                      for (final o in opts) {
                        if (o.id != only.id) {
                          _bloc.add(UnselectPackageOption(option: o));
                          _bloc.add(PackageOptionAmountChanged(
                              option: o, numOfOption: 0));
                        } else {
                          _bloc.add(PackageOptionAmountChanged(
                              option: o, numOfOption: 1));
                        }
                      }
                      context.router.popForced(true);
                      delegate?.onConfirm(
                          entity: entity,
                          selectedOptions: [only],
                          numOfOptions: {only.id: 1});
                    } else {
                      context.router.popForced(true);
                      delegate?.onConfirm(
                          entity: entity,
                          selectedOptions: so,
                          numOfOptions: no);
                    }
                  } else {
                    ToastUtils.show(context,
                        message: context.pleaseSelectAllFields);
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

class UsingServiceOptionsWidget extends StatelessWidget {
  final PackageServiceEntity? packageServiceEntity;
  final CartItemEntity entity;
  final List<CartItemOptionEntity> selectedOptions;
  final Map<String, int> numOfOptions;
  final SelectOptionCallback? onSelected;
  final UnselectOptionCallback? onUnselected;
  final IncreaseOptionCallback? onIncrease;
  final DecreaseOptionCallback? onDecrease;
  final bool limitToOne;

  const UsingServiceOptionsWidget({
    super.key,
    this.packageServiceEntity,
    required this.entity,
    this.selectedOptions = const [],
    this.numOfOptions = const {},
    this.onUnselected,
    this.onSelected,
    this.onDecrease,
    this.onIncrease,
    this.limitToOne = false,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context
        .select<CartServiceItemEditBloc, bool>((b) => b.state.isInitialLoading);
    final numOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, int>?>(
            (b) => b.state.numOfOptions);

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
          visible: !isInitialLoading,
          replacement: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) => LoadingSkeleton(
                height: UISizes.height.h80,
                width: double.maxFinite,
                borderRadius: UISizes.square.r8),
            separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h16),
            itemCount: 3,
          ),
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) {
              final option = packageServiceEntity!.options.elementAt(idx);
              final raw = numOfOptions?[option.id] ?? 0;
              final v = limitToOne ? (raw > 1 ? 1 : raw) : raw;
              return UsedTimeServiceItem(
                limitToOne: limitToOne,
                isSelected: selectedOptions.any((e) => e.id == option.id),
                entity: option,
                onSelected: onSelected,
                onUnselected: onUnselected,
                numOfOption: v,
                onDecrease: onDecrease,
                onIncrease: onIncrease,
              );
            },
            separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h16),
            itemCount: packageServiceEntity?.options.length ?? 0,
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }
}

class UsedTimeServiceItem extends StatelessWidget {
  final PackageServiceOptionEntity entity;
  final bool isSelected;
  final UnselectOptionCallback? onUnselected;
  final SelectOptionCallback? onSelected;
  final int numOfOption;
  final IncreaseOptionCallback? onIncrease;
  final DecreaseOptionCallback? onDecrease;
  final bool limitToOne;

  const UsedTimeServiceItem({
    super.key,
    required this.entity,
    this.isSelected = false,
    this.numOfOption = 0,
    this.onSelected,
    this.onUnselected,
    this.onDecrease,
    this.onIncrease,
    this.limitToOne = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color minusIconColor = limitToOne
        ? UIColors.gray500
        : ((isSelected && numOfOption > 0)
            ? UIColors.primary
            : UIColors.gray500);

    final Color plusIconColor = limitToOne
        ? UIColors.gray500
        : (isSelected ? UIColors.primary : UIColors.gray500);

    return GestureDetector(
      onTap: () {
        if (isSelected) {
          onUnselected?.call(entity);
        } else {
          onSelected?.call(entity);
        }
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
                  title: context.numOfMinutes(int.tryParse(entity.title) ?? 0),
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
                  if (!isSelected) return;
                  if (limitToOne) {
                    if (numOfOption == 1) {
                      onDecrease?.call(entity, 0);
                      onUnselected?.call(entity);
                      return;
                    }
                    onDecrease?.call(entity, 0);
                    return;
                  }
                  if (numOfOption <= 0) return;
                  onDecrease?.call(entity, numOfOption - 1);
                },
                background: Colors.transparent,
                child: SvgPicture.asset(
                  UISvgs.fullMinusSvg,
                  colorFilter:
                      ColorFilter.mode(minusIconColor, BlendMode.srcIn),
                ),
              ),
              Container(
                width: UISizes.width.w20,
                alignment: Alignment.center,
                child: UIText(
                  title: (limitToOne
                          ? (numOfOption > 1 ? 1 : numOfOption)
                          : numOfOption)
                      .toString(),
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w400,
                  titleColor: UIColors.title,
                ),
              ),
              UIIconButton(
                onPressed: () {
                  if (!isSelected) return;
                  if (limitToOne) {
                    if (numOfOption >= 1) return;
                    onIncrease?.call(entity, 1);
                    return;
                  }
                  onIncrease?.call(entity, numOfOption + 1);
                },
                background: Colors.transparent,
                child: SvgPicture.asset(
                  UISvgs.fullPlusSvg,
                  colorFilter: ColorFilter.mode(plusIconColor, BlendMode.srcIn),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
