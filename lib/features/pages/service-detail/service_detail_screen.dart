import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/main/main_screen.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_basic_info_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_detail_footer_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_promotion_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_review_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_serve_time.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:uuid/uuid.dart';

mixin ServiceDetailScreenInterface {
  void onBackPressed();
  void onFavoritePressed();
  void onPackageServiceItemSelect(String id);
}

@RoutePage()
class ServiceDetailScreen extends StatefulWidget {
  final String id;

  const ServiceDetailScreen({
    super.key,
    required this.id,
  });
  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen>
    with
        ServiceDetailScreenInterface,
        CartServiceItemSelectPackageDialogDelegate,
        CartServiceItemTimeDialogV2Delegate,
        DialogLoginMixin {
  late ServiceDetailBloc _bloc;
  late CartBloc _cartBloc;
  late StorageRepository _storage;
  late CartServiceItemEditBloc _cartServiceItemEditBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ServiceDetailBloc>();
    _cartBloc = featureLocator.get<CartBloc>();
    _storage = dataLocator.get<StorageRepository>();
    _cartServiceItemEditBloc = featureLocator.get<CartServiceItemEditBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FetchServiceDetailEvent(id: widget.id));
    });
  }

  @override
  void dispose() {
    super.dispose();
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
                child:
                    BlocSelector<ServiceDetailBloc, ServiceDetailState, bool>(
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
                          const ServiceBasicInfoWidget(),
                          SizedBox(height: UISizes.height.h24),
                          const ServiceServeTime(),
                          SizedBox(height: UISizes.height.h24),
                          BlocSelector<ServiceDetailBloc, ServiceDetailState,
                              List<PackageServiceEntity>>(
                            selector: (state) => state.selectedPackages,
                            builder: (_, packages) {
                              return ServicePackageWidget(
                                onItemSelect: onPackageServiceItemSelect,
                                selectedPackages: packages,
                              );
                            },
                          ),
                          SizedBox(height: UISizes.height.h24),
                          ServicePromotionWidget(packageId: widget.id),
                          SizedBox(height: UISizes.height.h24),
                          ServiceReviewWidget(bloc: _bloc),
                          SizedBox(height: UISizes.height.h24),
                        ],
                      ),
                    ),
                  ),
                ),
                BlocSelector<ServiceDetailBloc, ServiceDetailState,
                    ServiceEntity?>(
                  selector: (state) => state.entity,
                  builder: (_, entity) {
                    return ServiceDetailFooterWidget(
                      entity: entity,
                      onAddToCart: addComboToCart,
                      onPurchase: purchaseCombo,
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

  void purchaseCombo(ServiceEntity entity) {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    if (_bloc.state.selectedPackages.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectService);
      return;
    }

    if (_bloc.state.addresses.isEmpty) {
      showFirstTimeAddressDialog(
        context,
        onReload: () {
          _bloc.add(FetchServiceDetailEvent(id: widget.id));
        },
      );
      return;
    }

    onEditPackages(
      entity,
      _bloc.state.selectedPackages,
      flowMode: BookingFlowMode.purchase,
    );
  }

  void onEditPackages(
    ServiceEntity cartEntity,
    List<PackageServiceEntity> entities, {
    required BookingFlowMode flowMode,
  }) async {
    _cartServiceItemEditBloc.add(CartServiceItemClearEvent());
    for (int idx = 0; idx < entities.length; idx++) {
      final CartItemEntity entity = entities[idx];
      final bool isLastItem = idx == entities.length - 1;
      if (!mounted) return;
      final cartPackages = CartServiceItemSelectPackageDialog(
        entity: entity,
        limitToOne: true,
        allowQuantityAdjust: true,
        bloc: _cartServiceItemEditBloc,
      )
        ..initialize(context: context)
        ..delegate = this;

      final result = await cartPackages.show();
      if (!result) {
        if (flowMode == BookingFlowMode.purchase) return;
        continue;
      }

      final CartEntity tempCart = CartEntity(
        id: cartEntity.id,
        title: cartEntity.title,
        thumbnail: cartEntity.thumbnail,
        type: CartType.package,
        items: [entity],
        surcharges: cartEntity.surcharges,
        usageTime: cartEntity.usageTime,
      );

      final cartTimesV2 = CartServiceItemSelectTimeDialogV2(
        cartEntity: tempCart,
        entity: entity,
        flowMode: flowMode,
        bloc: _cartServiceItemEditBloc,
        onAddToCart: flowMode == BookingFlowMode.addToCart && isLastItem
            ? () async {
                if (!mounted) return;
                _cartBloc.add(AddToCartEvent(
                  entity: cartEntity,
                  items: _bloc.state.selectedPackages,
                  onSuccess: () {
                    ToastUtils.show(
                      context,
                      title: context.addToCartSuccessful,
                      message: context
                          .addToCartMessage(cartEntity.title.toUpperCase()),
                      bgColor: UIColors.green300,
                      prColor: UIColors.green500,
                    );
                  },
                  onFailure: () {
                    ToastUtils.show(
                      context,
                      title: context.addToCartSuccessful,
                      message: context
                          .updateCartMessage(cartEntity.title.toUpperCase()),
                      bgColor: UIColors.orange300,
                      prColor: UIColors.orange500,
                    );
                  },
                ));
              }
            : null,
        onPurchaseNavigate: (flowMode == BookingFlowMode.purchase && isLastItem)
            ? () {
                if (!mounted) return;
                _cartBloc.add(AddToCartEvent(
                  entity: cartEntity,
                  items: _bloc.state.selectedPackages,
                ));
                context.router.push(PaymentRoute(entities: [cartEntity]));
              }
            : null,
      )
        ..initialize(context: context)
        ..delegate = this;

      final resultTime = await cartTimesV2.show();
      if (!resultTime) return;
    }
  }

  void addComboToCart(ServiceEntity entity) {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    if (_bloc.state.selectedPackages.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectService);
      return;
    }
    onEditPackages(
      entity,
      _bloc.state.selectedPackages,
      flowMode: BookingFlowMode.addToCart,
    );
  }

  @override
  void onBackPressed() {
    context.router.popForced();
  }

  @override
  void onFavoritePressed() {
    _bloc.add(ToggleFavoriteEvent(packageId: widget.id));
  }

  @override
  void onPackageServiceItemSelect(String id) {
    _bloc.add(SelectedPackageEvent(id: id));
  }

  @override
  void onConfirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> selectedOptions,
    required Map<String, int> numOfOptions,
  }) {
    for (var option in selectedOptions) {
      option.uuid = const Uuid().v4();
      option.numOfOption = numOfOptions[option.id] ?? 0;
    }
    entity.selectedOptions = selectedOptions;
  }

  @override
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {
    for (var o in options) {
      o.isSelected = true;
    }
    entity.selectedOptions = options;
  }

  @override
  void requestLogin() {
    SkipDialog()
      ..initialize(context: context)
      ..show();
  }
}
