import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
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
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:uuid/uuid.dart';

@RoutePage()
class TechnicianDetailScreen extends StatefulWidget {
  final String expertiseId;
  const TechnicianDetailScreen({super.key, required this.expertiseId});

  @override
  State<TechnicianDetailScreen> createState() => _TechnicianDetailScreenState();
}

class _TechnicianDetailScreenState extends State<TechnicianDetailScreen>
    with
        DialogLoginMixin,
        CartServiceItemSelectPackageDialogDelegate,
        CartServiceItemTimeDialogV2Delegate {
  late TechnicianDetailBloc _bloc;
  late CartBloc _cartBloc;
  late StorageRepository _storage;
  late CartServiceItemEditBloc _cartServiceItemEditBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianDetailBloc>();
    _cartBloc = featureLocator.get<CartBloc>();
    _storage = dataLocator.get<StorageRepository>();
    _cartServiceItemEditBloc = featureLocator.get<CartServiceItemEditBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialStaffDetailEvent(id: widget.expertiseId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.technicianDetails),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TechnicianDetailInfoWidget(),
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

  String? _resolvePackageId(PackageServiceEntity p) {
    final sid = p.id.trim();
    return _bloc.state.serviceToPackageId[sid];
  }

  ServiceEntity? _findServiceByPackageId(String packageId) {
    final list = _bloc.state.packages;
    final i = list.indexWhere((e) => e.id.trim() == packageId.trim());
    return (i >= 0) ? list[i] : null;
  }

  List<PackageServiceEntity> _itemsOfSamePackage(String packageId) {
    final map = _bloc.state.serviceToPackageId;
    return _bloc.state.selectedPackages
        .where((p) => map[p.id.trim()] == packageId)
        .toList();
  }

  void addComboToCart() {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    final sp = List<PackageServiceEntity>.from(_bloc.state.selectedPackages);
    if (sp.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectService);
      return;
    }
    final active = sp.first;
    final packageId = _resolvePackageId(active);
    if (packageId == null) {
      ToastUtils.show(context, message: 'Không tìm thấy dịch vụ đã chọn.');
      return;
    }
    final target = _findServiceByPackageId(packageId);
    if (target == null) {
      ToastUtils.show(context, message: 'Không tìm thấy dịch vụ đã chọn.');
      return;
    }
    final itemsOfTarget = _itemsOfSamePackage(packageId);

    _cartBloc.add(AddToCartEvent(entity: target, items: itemsOfTarget));

    ToastUtils.show(
      context,
      title: context.addToCartSuccessful,
      message: context.addToCartMessage(context.all),
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );
  }

  void purchaseCombo() async {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    final sp = List<PackageServiceEntity>.from(_bloc.state.selectedPackages);
    if (sp.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectService);
      return;
    }

    if (_bloc.state.addresses.isEmpty) {
      PaymentAddressFirstTimeDialog()
        ..initialize(context: context)
        ..delegate = AddressDialogReloadDelegate(() {
          _bloc.add(InitialStaffDetailEvent(id: widget.expertiseId));
        })
        ..show();
      return;
    }
    double? distanceKm;
    ExpertiseTechnicianDistanceEntity? picked;
    final expertiseId = _bloc.state.expertiseId;
    final techList = _bloc.state.techniciansDistance;
    if (expertiseId != null && techList.isNotEmpty) {
      final i = techList.indexWhere((e) => e.id == expertiseId);
      if (i >= 0) {
        picked = techList[i];
        distanceKm = picked.distance.toDouble();
      }
    }
    if (distanceKm == null || distanceKm >= 10) {
      ToastUtils.show(
        context,
        message: 'Vui lòng chọn Kỹ thuật viên khác (khoảng cách < 10km).',
      );
      return;
    }

    final active = sp.first;
    final packageId = _resolvePackageId(active);
    if (packageId == null) {
      ToastUtils.show(context, message: 'Không tìm thấy dịch vụ đã chọn.');
      return;
    }
    final target = _findServiceByPackageId(packageId);
    if (target == null) {
      ToastUtils.show(context, message: 'Không tìm thấy dịch vụ đã chọn.');
      return;
    }
    final itemsOfTarget = _itemsOfSamePackage(packageId);

    _cartBloc.add(AddToCartEvent(entity: target, items: itemsOfTarget));

    ToastUtils.show(
      context,
      title: context.addToCartSuccessful,
      message: context.addToCartMessage(context.all),
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );

    await onEditPackages(target, itemsOfTarget, picked);
  }

  Future<void> onEditPackages(
      ServiceEntity cartEntity,
      List<PackageServiceEntity> entities,
      ExpertiseTechnicianDistanceEntity? picked,
      ) async {
    _cartServiceItemEditBloc.add(CartServiceItemClearEvent());
    for (CartItemEntity entity in entities) {
      if (!mounted) return;

      final cartPackages = CartServiceItemSelectPackageDialog(
        entity: entity,
        limitToOne: true,
        allowQuantityAdjust: false,
        bloc: _cartServiceItemEditBloc,
      )
        ..initialize(context: context)
        ..delegate = this;

      final result = await cartPackages.show();
      if (!result) {
        return;
      }

      if (picked != null) {
        for (final opt in entity.selectedOptions) {
          opt.technicians = [picked];
          if (opt.numOfOption <= 0) opt.numOfOption = 1;
        }
      }

      final cartTimes = CartServiceItemSelectTimeDialogV2(
        cartEntity: CartEntity(
          id: cartEntity.id,
          serviceId: cartEntity.serviceId,
          title: cartEntity.title,
          thumbnail: cartEntity.thumbnail,
          type: CartType.package,
          items: [entity],
          surcharges: cartEntity.surcharges ?? [],
          usageTime: cartEntity.usageTime,
        ),
        entity: entity,
        bloc: _cartServiceItemEditBloc,
        flowMode: BookingFlowMode.purchase,
      )
        ..initialize(context: context)
        ..delegate = this;

      final ok = await cartTimes.show();
      if (!ok) return;
    }

    if (mounted) {
      context.router.push(PaymentRoute(entities: [cartEntity]));
    }
  }

  @override
  void onConfirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> selectedOptions,
    required Map<String, int> numOfOptions,
  }) {
    if (selectedOptions.isEmpty) return;
    final one = selectedOptions.first;
    const qty = 1;
    one.uuid = const Uuid().v4();
    one.numOfOption = qty;
    entity.selectedOptions = [one];
    _cartBloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {
    if (options.isEmpty) return;
    for (final o in options) {
      o.isSelected = true;
    }
    entity.selectedOptions = options;
    _cartBloc.add(UpdateCartItemEvent(entity: entity));
  }
}
