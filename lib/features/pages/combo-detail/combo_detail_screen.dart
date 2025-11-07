import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/combo-detail/bloc/combo_detail_bloc.dart';
import 'package:glasses/features/pages/combo-detail/widgets/combo_basic_info_widget.dart';
import 'package:glasses/features/pages/combo-detail/widgets/combo_detail_footer_widget.dart';
import 'package:glasses/features/pages/combo-detail/widgets/combo_promotion_widget.dart';
import 'package:glasses/features/pages/combo-detail/widgets/combo_review_widget.dart';
import 'package:glasses/features/pages/combo-detail/widgets/combo_service_package_widget.dart';
import 'package:glasses/features/pages/main/main_screen.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_serve_time.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

mixin ComboDetailScreenInterface {
  void onBackPressed();
  void onFavoritePressed();
  void onPackageServiceItemSelect(String id);
}

@RoutePage()
class ComboDetailScreen extends StatefulWidget {
  final String id;

  const ComboDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<ComboDetailScreen> createState() => _ComboDetailScreenState();
}

class _ComboDetailScreenState extends State<ComboDetailScreen>
    with
        ComboDetailScreenInterface,
        ChooseComboPackageDialogDelegate,
        DialogLoginMixin {
  late ComboDetailBloc _bloc;
  late CartBloc _cartBloc;
  late StorageRepository _storage;

  @override
  void initState() {
    _bloc = featureLocator.get<ComboDetailBloc>();
    _cartBloc = featureLocator.get<CartBloc>();
    _storage = dataLocator.get<StorageRepository>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FetchComboDetailEvent(id: widget.id));
    });
    LogUtils.d("Id của tôi là ${widget.id}");
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: Stack(
        children: [
          Image.asset(
            UIImages.serviceHeader,
            height: UISizes.height.h184,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top,
            left: UISizes.square.r12,
            child: GestureDetector(
              onTap: onBackPressed,
              child: Container(
                height: UISizes.square.r44,
                width: UISizes.square.r44,
                decoration: BoxDecoration(
                  color: UIColors.white.withOpacity(0.56),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: UIColors.black.withOpacity(0.04),
                      blurRadius: UISizes.square.r12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(UISizes.square.r10),
                child: SvgPicture.asset(UISvgs.arrowLeftSvg),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top,
            right: UISizes.square.r12,
            child: GestureDetector(
              onTap: onFavoritePressed,
              child: Container(
                height: UISizes.square.r44,
                width: UISizes.square.r44,
                decoration: BoxDecoration(
                  color: UIColors.white.withOpacity(0.56),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: UIColors.black.withOpacity(0.04),
                      blurRadius: UISizes.square.r12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(UISizes.square.r10),
                child: BlocSelector<ComboDetailBloc, ComboDetailState, bool>(
                  selector: (state) => state.isFavorite,
                  builder: (context, isFavorite) {
                    return SvgPicture.asset(
                      UISvgs.heartSvg,
                      colorFilter: ColorFilter.mode(
                        isFavorite ? UIColors.red500 : UIColors.black,
                        BlendMode.srcIn,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: UISizes.height.h160),
            decoration: BoxDecoration(
              color: UIColors.background,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(UISizes.square.r24),
                topRight: Radius.circular(UISizes.square.r24),
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(
                      left: UISizes.square.r16,
                      right: UISizes.square.r16,
                      top: UISizes.square.r16,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const ComboBasicInfoWidget(),
                          SizedBox(height: UISizes.height.h24),
                          const ServiceServeTime(),
                          SizedBox(height: UISizes.height.h24),
                          const ComboServicePackageWidget(),
                          SizedBox(height: UISizes.height.h24),
                          const ComboPromotionWidget(),
                          SizedBox(height: UISizes.height.h24),
                          ComboReviewWidget(bloc: _bloc),
                          SizedBox(height: UISizes.height.h24),
                        ],
                      ),
                    ),
                  ),
                ),
                BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
                  selector: (state) => state.entity,
                  builder: (_, entity) {
                    return ComboDetailFooterWidget(
                      onPurchase: _openChoosePackageDialogForCheckout,
                      onAddToCart: _openChoosePackageDialogForAdd,
                      entity: entity,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showChoosePackageDialog(
      ComboEntity entity, ChooseComboFooterAction action) {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    ChooseComboPackageDialog(
      bloc: _bloc,
      footerAction: action,
    )
      ..delegate = this
      ..initialize(context: context)
      ..setPackages(entity.packages)
      ..show();
  }

  void _openChoosePackageDialogForCheckout(ComboEntity entity) {
    _showChoosePackageDialog(entity, ChooseComboFooterAction.buyNow);
  }

  void _openChoosePackageDialogForAdd(ComboEntity entity) {
    _showChoosePackageDialog(entity, ChooseComboFooterAction.addToCart);
  }

  void purchaseCombo(ComboEntity entity) =>
      _openChoosePackageDialogForCheckout(entity);

  @override
  void addComboToCart(ComboEntity entity) {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    final PackageComboEntity? selectedPackage = _bloc.state.selectedPackage;
    if (selectedPackage == null) {
      ToastUtils.show(context,
          message: context.pleaseChooseThePackageInTheCombo);
      return;
    }
    final cart = cartFromCombo(entity, selectedPackage);
    _cartBloc.add(AddToCartEvent(
        entity: cart,
        items: cart.items,
        onSuccess: () {
          ToastUtils.show(
            context,
            title: context.addToCartSuccessful,
            message: context.addToCartMessage(entity.title.toUpperCase()),
            bgColor: UIColors.green300,
            prColor: UIColors.green500,
          );
        },
        onFailure: () {
          ToastUtils.show(
            context,
            title: context.addToCartSuccessful,
            message: context.updateCartMessage(entity.title.toUpperCase()),
            bgColor: UIColors.orange300,
            prColor: UIColors.orange500,
          );
        }));
  }

  @override
  void checkoutCombo(ComboEntity entity) {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    final PackageComboEntity? selected = _bloc.state.selectedPackage;
    if (selected == null) {
      return;
    }
    final cart = cartFromCombo(entity, selected);
    context.router.push(PaymentRoute(entities: [cart]));
  }

  @override
  void onBackPressed() {
    context.router.popForced();
  }

  @override
  void onFavoritePressed() {
    _bloc.add(ToggleFavoriteEvent(comboId: widget.id));
  }

  @override
  void onPackageServiceItemSelect(String id) {
    // _cartBloc.add(SelectedPackageEvent(id: id));
  }

  @override
  void requestLogin() {
    SkipDialog()
      ..initialize(context: context)
      ..show();
  }
}
