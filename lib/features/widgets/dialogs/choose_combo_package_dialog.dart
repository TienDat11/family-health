part of 'dialogs.dart';

mixin ChooseComboPackageDialogDelegate {
  void addComboToCart(ComboEntity entity);
  void checkoutCombo(ComboEntity entity);
}

enum ChooseComboFooterAction { addToCart, buyNow }

class _PackageLayoutMetrics {
  final double priceBoxWidth;
  final double titleBoxHeight;
  final double titlePriceGap;
  const _PackageLayoutMetrics({
    required this.priceBoxWidth,
    required this.titleBoxHeight,
    required this.titlePriceGap,
  });
}

class ChooseComboPackageDialog extends BaseDialog {
  final ComboDetailBloc bloc;
  final ChooseComboFooterAction footerAction;
  ChooseComboPackageDialogDelegate? delegate;

  ChooseComboPackageDialog({
    required this.bloc,
    required this.footerAction,
  });

  late List<PackageComboEntity> packages;

  void setPackages(List<PackageComboEntity> params) {
    packages = params;
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.selectPackageInCombo,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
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
      bloc: bloc,
      builder: (context, isLoading) {
        return FlexibleScrollView(
          child: Container(
            decoration: BoxDecoration(color: UIColors.white),
            margin: EdgeInsets.only(top: UISizes.height.h16),
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final metrics =
                    _computeLayoutMetrics(context, constraints.maxWidth);
                return Column(
                  children: [
                    BlocSelector<ComboDetailBloc, ComboDetailState,
                        PackageComboEntity?>(
                      selector: (state) => state.selectedPackage,
                      builder: (_, selectedPackage) {
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          separatorBuilder: (_, __) =>
                              SizedBox(height: UISizes.height.h16),
                          itemBuilder: (_, idx) {
                            final entity = packages[idx];
                            return _buildPackageListItem(
                              context,
                              metrics: metrics,
                              selectedPackage: selectedPackage,
                              entity: entity,
                            );
                          },
                          itemCount: packages.length,
                        );
                      },
                    ),
                    SizedBox(height: UISizes.square.r32),
                    _buildSingleFooter(context),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildSingleFooter(BuildContext context) {
    return BlocSelector<ComboDetailBloc, ComboDetailState, PackageComboEntity?>(
      selector: (state) => state.selectedPackage,
      builder: (_, selectedPackage) {
        final enabled = selectedPackage != null;
        final isAdd = footerAction == ChooseComboFooterAction.addToCart;

        final onPressed = !enabled
            ? null
            : () {
                final combo = bloc.state.entity;
                if (combo == null) return;
                context.router.popForced();
                if (isAdd) {
                  delegate?.addComboToCart(combo);
                } else {
                  delegate?.checkoutCombo(combo);
                }
              };

        final style = isAdd
            ? ElevatedButton.styleFrom(
                backgroundColor: UIColors.white,
                fixedSize: Size(double.infinity, UISizes.height.h40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UISizes.square.r8),
                ),
              ).merge(AppButtonStyle.primaryOutlineButtonStyle)
            : ElevatedButton.styleFrom(
                backgroundColor: UIColors.primary,
                fixedSize: Size(double.infinity, UISizes.height.h40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UISizes.square.r8),
                ),
              ).merge(AppButtonStyle.fullFillButtonStyle);

        final child = isAdd
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    UISvgs.cartSvg,
                    colorFilter:
                        ColorFilter.mode(UIColors.primary, BlendMode.srcIn),
                  ),
                  SizedBox(width: UISizes.width.w4),
                  UIText(
                    title: context.addToCart,
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp13,
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UIText(
                    title: context.buyNow,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp13,
                  ),
                  SizedBox(width: UISizes.width.w4),
                  SizedBox(
                    width: UISizes.square.r20,
                    height: UISizes.square.r20,
                    child: SvgPicture.asset(UISvgs.directionRightSvg),
                  ),
                ],
              );

        return SizedBox(
          width: double.infinity,
          child: UIFullFillButton(
            onPressed: onPressed,
            style: style,
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildPackageListItem(
    BuildContext context, {
    required PackageComboEntity entity,
    required _PackageLayoutMetrics metrics,
    PackageComboEntity? selectedPackage,
  }) {
    final isSelected = selectedPackage?.id == entity.id;

    final service = entity.service;
    final option = entity.serviceOption;

    final String serviceName = service?.title ?? entity.title;
    final String optionName = option?.title ?? '';

    final String fullTitle = '$serviceName x ${optionName.withMinutesSuffix()}';

    return GestureDetector(
      onTap: () => bloc.add(SelectedPackageEvent(entity: entity)),
      child: Container(
        padding: EdgeInsets.all(UISizes.square.r12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          color: isSelected ? UIColors.lightBlue50 : UIColors.white,
          border:
              Border.all(color: isSelected ? UIColors.primary : UIColors.white),
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SizedBox(
                    height: metrics.titleBoxHeight,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: UIText(
                        title: fullTitle,
                        titleSize: UISizes.font.sp16,
                        titleColor: UIColors.primary,
                        fontWeight: FontWeight.w600,
                        overflow: TextOverflow.visible,
                        maxLines: null,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: metrics.titlePriceGap),
                SizedBox(
                  width: metrics.priceBoxWidth,
                  child: Align(
                    alignment: Alignment.topRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.topRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (entity.discount != 0) ...[
                            UIText(
                              title: context.vnd(
                                MoneyUtils.getServiceMoney(
                                    price: entity.price, discount: 0),
                              ),
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.discountPrice,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.lineThrough,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            SizedBox(width: UISizes.width.w4),
                          ],
                          UIText(
                            title: context.vnd(
                              MoneyUtils.getServiceMoney(
                                  price: entity.price,
                                  discount: entity.discount),
                            ),
                            titleSize: UISizes.font.sp18,
                            titleColor: UIColors.green500,
                            fontWeight: FontWeight.w700,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h4),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title:
                        "${entity.numberUse} ${entity.giveMore == 0 ? '' : '+ ${entity.giveMore}'} lần sử dụng",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w400,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                SizedBox(width: UISizes.width.w8),
                UIText(
                  title: context
                      .usageTimeFormatted(bloc.state.entity?.usageTime ?? 0),
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  _PackageLayoutMetrics _computeLayoutMetrics(
      BuildContext context, double maxWidth) {
    final double itemPaddingLR = UISizes.square.r12;
    final double titlePriceGap = UISizes.width.w8;
    final double strikeToNewGap = UISizes.width.w4;

    final textScale = MediaQuery.textScaleFactorOf(context);
    final titleStyle = TextStyle(
      fontSize: UISizes.font.sp16,
      fontWeight: FontWeight.w600,
      color: UIColors.primary,
    );
    final newPriceStyle = TextStyle(
      fontSize: UISizes.font.sp18,
      fontWeight: FontWeight.w700,
      color: UIColors.green500,
    );
    final oldPriceStyle = TextStyle(
      fontSize: UISizes.font.sp14,
      fontWeight: FontWeight.w400,
      color: UIColors.discountPrice,
      decoration: TextDecoration.lineThrough,
    );

    double priceBoxMaxWidth = 0;
    for (final p in packages) {
      final newPriceTxt = context.vnd(
        MoneyUtils.getServiceMoney(price: p.price, discount: p.discount),
      );
      final newW = _measureTextWidth(newPriceTxt, newPriceStyle, textScale);
      double clusterW = newW;
      if (p.discount != 0) {
        final oldPriceTxt = context.vnd(
          MoneyUtils.getServiceMoney(price: p.price, discount: 0),
        );
        final oldW = _measureTextWidth(oldPriceTxt, oldPriceStyle, textScale);
        clusterW = oldW + strikeToNewGap + newW;
      }
      if (clusterW > priceBoxMaxWidth) priceBoxMaxWidth = clusterW;
    }

    final double titleMaxWidth =
        maxWidth - (itemPaddingLR * 2) - priceBoxMaxWidth - titlePriceGap;
    final double titleMaxWidthClamped = titleMaxWidth.clamp(80.0, maxWidth);

    double titleMaxHeight = 0;
    for (final p in packages) {
      final service = p.service;
      final option = p.serviceOption;
      final String serviceName = service?.title ?? p.title;
      final String optionName = option?.title ?? '';
      final String fullTitle =
          '$serviceName x ${optionName.withMinutesSuffix()}';

      final h = _measureTextHeight(
          fullTitle, titleStyle, textScale, titleMaxWidthClamped);
      if (h > titleMaxHeight) titleMaxHeight = h;
    }

    return _PackageLayoutMetrics(
      priceBoxWidth: priceBoxMaxWidth,
      titleBoxHeight: titleMaxHeight,
      titlePriceGap: titlePriceGap,
    );
  }

  double _measureTextWidth(String text, TextStyle style, double textScale) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaleFactor: textScale,
      maxLines: 1,
    )..layout();
    return tp.size.width;
  }

  double _measureTextHeight(
    String text,
    TextStyle style,
    double textScale,
    double maxWidth,
  ) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaleFactor: textScale,
      maxLines: null,
    )..layout(maxWidth: maxWidth);
    return tp.size.height;
  }
}
