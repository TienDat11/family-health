part of 'dialogs.dart';

mixin ChooseComboPackageDialogDelegate {
  void addComboToCart(ComboEntity entity);
  void checkoutCombo(ComboEntity entity);
}

class ChooseComboPackageDialog extends BaseDialog {
  final ComboDetailBloc bloc;

  ChooseComboPackageDialogDelegate? delegate;

  ChooseComboPackageDialog({required this.bloc});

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
            child: Column(
              children: [
                BlocSelector<ComboDetailBloc, ComboDetailState,
                    PackageComboEntity?>(
                  selector: (state) => state.selectedPackage,
                  builder: (_, selectedPackage) {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, __) {
                        return SizedBox(height: UISizes.height.h16);
                      },
                      itemBuilder: (_, idx) {
                        PackageComboEntity entity = packages.elementAt(idx);
                        return _buildPackageListItem(
                          context,
                          selectedPackage: selectedPackage,
                          entity: entity,
                        );
                      },
                      itemCount: packages.length,
                    );
                  },
                ),
                SizedBox(height: UISizes.square.r32),
                Row(
                  children: [
                    Expanded(
                      child: UIFullFillButton(
                        onPressed: () {
                          if (bloc.state.entity == null) {
                            return;
                          }
                          context.router.popForced();
                          delegate?.addComboToCart(bloc.state.entity!);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: UIColors.white,
                          fixedSize: Size(double.infinity, UISizes.height.h40),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              UISizes.square.r8,
                            ),
                          ),
                        ).merge(AppButtonStyle.primaryOutlineButtonStyle),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              UISvgs.cartSvg,
                              colorFilter: ColorFilter.mode(
                                UIColors.primary,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: UISizes.width.w4),
                            UIText(
                              title: context.addToCart,
                              titleColor: UIColors.primary,
                              fontWeight: FontWeight.w500,
                              titleSize: UISizes.font.sp13,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: UISizes.width.w8),
                    Expanded(
                      child: UIFullFillButton(
                        onPressed: () {
                          if (bloc.state.entity == null) {
                            return;
                          }
                          context.router.popForced();
                          delegate?.checkoutCombo(bloc.state.entity!);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: UIColors.primary,
                          fixedSize: Size(double.infinity, UISizes.height.h40),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(UISizes.square.r8),
                          ),
                        ).merge(AppButtonStyle.fullFillButtonStyle),
                        child: Row(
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
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPackageListItem(
    BuildContext context, {
    PackageComboEntity? selectedPackage,
    required PackageComboEntity entity,
  }) {
    return GestureDetector(
      onTap: () {
        bloc.add(SelectedPackageEvent(entity: entity));
      },
      child: Container(
        padding: EdgeInsets.all(UISizes.square.r12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          color: (selectedPackage?.id == entity.id)
              ? UIColors.lightBlue50
              : UIColors.white,
          border: Border.all(
            color: (selectedPackage?.id == entity.id)
                ? UIColors.primary
                : UIColors.white,
          ),
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                UIText(
                  title: entity.title,
                  titleSize: UISizes.font.sp16,
                  titleColor: UIColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                const Spacer(),
                Visibility(
                  visible: entity.discount != 0,
                  child: UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: entity.price,
                      discount: 0,
                    )),
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.discountPrice,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                SizedBox(width: UISizes.width.w4),
                UIText(
                  title: context.vnd(MoneyUtils.getServiceMoney(
                    price: entity.price,
                    discount: entity.discount,
                  )),
                  titleSize: UISizes.font.sp18,
                  titleColor: UIColors.green500,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h4),
            Row(
              children: [
                UIText(
                  title:
                      "${entity.numberUse} ${entity.giveMore == 0 ? '' : '+ ${entity.giveMore}'} lần sử dụng",
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                ),
                const Spacer(),
                UIText(
                  title: context.usageTimeFormatted(
                      bloc.state.entity?.usageTime as List<int>),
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
}
