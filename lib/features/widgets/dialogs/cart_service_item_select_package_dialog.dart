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

  CartServiceItemSelectPackageDialog({required this.entity}) {
    _bloc = featureLocator.get<CartServiceItemEditBloc>();
    _bloc.add(CartServiceItemClearEvent());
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
                  final packageServiceEntity = ctx
                      .select<CartServiceItemEditBloc, PackageServiceEntity?>(
                    (b) => b.state.entity,
                  );

                  final numOfOptions =
                      ctx.select<CartServiceItemEditBloc, Map<String, int>?>(
                    (b) => b.state.numOfOptions,
                  );

                  if (selectedOptions == null &&
                      packageServiceEntity != null &&
                      packageServiceEntity.options.isNotEmpty) {
                    _bloc.add(SelectPackageOption(
                      option: packageServiceEntity.options.first,
                    ));
                  }

                  return UsingServiceOptionsWidget(
                    selectedOptions: selectedOptions ?? [],
                    numOfOptions: numOfOptions ?? {},
                    packageServiceEntity: packageServiceEntity,
                    entity: entity,
                    onSelected: (option) {
                      _bloc.add(SelectPackageOption(option: option));
                    },
                    onUnselected: (option) {
                      _bloc.add(UnselectPackageOption(option: option));
                    },
                    onIncrease: (option, newValue) {
                      _bloc.add(PackageOptionAmountChanged(
                        option: option,
                        numOfOption: newValue,
                      ));
                    },
                    onDecrease: (option, newValue) {
                      _bloc.add(PackageOptionAmountChanged(
                        option: option,
                        numOfOption: newValue,
                      ));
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
                  final numOfOptions = _bloc.state.numOfOptions;
                  final selectedOptions = _bloc.state.selectedOptions;
                  if (selectedOptions != null && numOfOptions != null) {
                    context.router.popForced(true);
                    delegate?.onConfirm(
                      entity: entity,
                      selectedOptions: selectedOptions,
                      numOfOptions: numOfOptions,
                    );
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
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<CartServiceItemEditBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    final numOfOptions =
        context.select<CartServiceItemEditBloc, Map<String, int>?>(
      (b) => b.state.numOfOptions,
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
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, idx) {
              final option = packageServiceEntity!.options.elementAt(idx);
              return UsedTimeServiceItem(
                isSelected: selectedOptions.any((e) => e.id == option.id),
                entity: option,
                onSelected: onSelected,
                onUnselected: onUnselected,
                numOfOption: numOfOptions?[option.id] ?? 0,
                onDecrease: onDecrease,
                onIncrease: onIncrease,
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemCount: packageServiceEntity?.options.length ?? 0,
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
  final UnselectOptionCallback? onUnselected;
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
    this.onUnselected,
    this.onDecrease,
    this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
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
                  if (numOfOption == 1) {
                    return;
                  }
                  onDecrease?.call(entity, numOfOption - 1);
                },
                background: Colors.transparent,
                child: SvgPicture.asset(
                  UISvgs.fullMinusSvg,
                  colorFilter: ColorFilter.mode(
                    (isSelected && numOfOption > 1)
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
                  onDecrease?.call(entity, numOfOption + 1);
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
