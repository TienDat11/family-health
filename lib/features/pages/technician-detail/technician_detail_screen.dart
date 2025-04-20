import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/main/main_screen.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/pages/technician-detail/widget/technician_detail_footer_widget.dart';
import 'package:glasses/features/pages/technician-detail/widget/technician_detail_info_widget.dart';
import 'package:glasses/features/pages/technician-detail/widget/technician_detail_services_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:uuid/uuid.dart';

@RoutePage()
class TechnicianDetailScreen extends StatefulWidget {
  final String expertiseId;
  const TechnicianDetailScreen({
    super.key,
    required this.expertiseId,
  });

  @override
  State<TechnicianDetailScreen> createState() => _TechnicianDetailScreenState();
}

class _TechnicianDetailScreenState extends State<TechnicianDetailScreen>
    with
        DialogLoginMixin,
        CartServiceItemSelectPackageDialogDelegate,
        CartServiceItemTimeDialogDelegate {
  late TechnicianDetailBloc _bloc;

  late CartBloc _cartBloc;
  late StorageRepository _storage;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianDetailBloc>();
    _cartBloc = featureLocator.get<CartBloc>();
    _storage = dataLocator.get<StorageRepository>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialStaffDetailEvent(id: widget.expertiseId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.technicianDetails,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TechnicianDetailInfoWidget(),
                  SizedBox(height: UISizes.height.h16),
                  TechnicianDetailServicesWidget(bloc: _bloc),
                ],
              ),
            ),
          ),
          TechnicianDetailFooterWidget(
            onAddToCart: addComboToCart,
            onPurchase: purchaseCombo,
          ),
        ],
      ),
    );
  }

  @override
  void requestLogin() {
    SkipDialog()
      ..initialize(context: context)
      ..show();
  }

  void addComboToCart() {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    if (_bloc.state.selectedPackages.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectService);
      return;
    }

    List<ServiceEntity> selectedServices = List.from(_bloc.state.packages);
    List<ServiceEntity> entities = [];
    List<PackageServiceEntity> selectedPackages =
        List.from(_bloc.state.selectedPackages);

    for (final selectedPackage in selectedPackages) {
      if (!entities.map((e) => e.id).contains(selectedPackage.packageId)) {
        entities.add(selectedServices
            .firstWhere((e) => e.id == selectedPackage.packageId));
      }
    }

    for (final entity in entities) {
      _cartBloc.add(AddToCartEvent(
        entity: entity,
        items: _bloc.state.selectedPackages,
      ));
    }

    ToastUtils.show(
      context,
      title: context.addToCartSuccessful,
      message: context.addToCartMessage(context.all),
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );
  }

  void purchaseCombo() {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    if (_bloc.state.selectedPackages.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectService);
      return;
    }

    List<ServiceEntity> selectedServices = List.from(_bloc.state.packages);
    List<ServiceEntity> entities = [];
    List<PackageServiceEntity> selectedPackages =
        List.from(_bloc.state.selectedPackages);

    for (final selectedPackage in selectedPackages) {
      if (!entities.map((e) => e.id).contains(selectedPackage.packageId)) {
        entities.add(selectedServices
            .firstWhere((e) => e.id == selectedPackage.packageId));
      }
    }

    for (final entity in entities) {
      _cartBloc.add(AddToCartEvent(
        entity: entity,
        items: _bloc.state.selectedPackages,
      ));
    }

    ToastUtils.show(
      context,
      title: context.addToCartSuccessful,
      message: context.addToCartMessage(context.all),
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );

    for (final entity in entities) {
      onEditPackages(entity, _bloc.state.selectedPackages);
    }
  }

  void onEditPackages(
    ServiceEntity cartEntity,
    List<PackageServiceEntity> entities,
  ) async {
    for (CartItemEntity entity in entities) {
      if (!mounted) return;
      final cartPackages = CartServiceItemSelectPackageDialog(entity: entity)
        ..initialize(context: context)
        ..delegate = this;

      final cartTimes = CartServiceItemSelectTimeDialog(
        cartEntity: cartEntity,
        entity: entity,
      )
        ..initialize(context: context)
        ..delegate = this;

      final result = await cartPackages.show();
      if (result) {
        await cartTimes.show();
      }
    }

    if (mounted) {
      // Safely access context after the loop
      context.router.push(PaymentRoute(entities: [cartEntity]));
    }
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
    _cartBloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onTimeDialogConfirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {
    for (var o in options) {
      o.isSelected = true;
    }
    entity.selectedOptions = options;
    _cartBloc.add(UpdateCartItemEvent(entity: entity));
  }
}
