import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_payment_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/payment_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:uuid/uuid.dart';

part 'order_detail_event.dart';
part 'order_detail_state.dart';

class OrderDetailBloc extends BaseBloc<OrderDetailEvent, OrderDetailState> {
  final FetchOrderDetailUseCase fetchOrderDetail;
  final GetTechnicianListWithDistanceUseCase fetchTechniciansWithDistance;
  final FetchPackageDetailUseCase fetchPackageDetail;
  final ForwardGeocodeAddressUseCase forwardGeocodeAddress;
  final UpdateAddressUseCase updateAddress;

  OrderDetailBloc({
    required this.fetchOrderDetail,
    required this.fetchTechniciansWithDistance,
    required this.fetchPackageDetail,
    required this.forwardGeocodeAddress,
    required this.updateAddress,
  }) : super(OrderDetailState.initialize()) {
    on<InitialOrderDetailEvent>(_onInitialOrderDetail);
    on<RefreshOrderDetailEvent>(_onRefreshOrderDetail);
    on<ReorderOrderDetailEvent>(_onReorderOrderDetail);
  }

  FutureOr<void> _onInitialOrderDetail(
    InitialOrderDetailEvent event,
    Emitter<OrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchOrderDetail.setParams(event.id);
      OrderEntity result = await fetchOrderDetail.exec();
      AddressEntity? resolved = await _resolveAndPersistAddress(result.address);
      emit(state.copyWith(
        isInitialLoading: false,
        entity: result,
        address: resolved ?? result.address,
        isCombo: result.type == CartType.combo,
        paymentDetail: result.payment,
        loadingPayment: false,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false, loadingPayment: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onRefreshOrderDetail(
    RefreshOrderDetailEvent event,
    Emitter<OrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isLoading: true));
    try {
      fetchOrderDetail.setParams(event.id);
      final result = await fetchOrderDetail.exec();
      emit(state.copyWith(
        isLoading: false,
        entity: result,
        address: result.address,
        isCombo: result.type == CartType.combo,
        paymentDetail: result.payment,
        loadingPayment: false,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isLoading: false, loadingPayment: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onReorderOrderDetail(
    ReorderOrderDetailEvent event,
    Emitter<OrderDetailState> emit,
  ) async {
    final order = state.entity;
    if (order == null) return;
    emit(state.copyWith(
      isReorderLoading: true,
      errorMessage: null,
      reorderCartEntities: const [],
    ));
    try {
      final carts = await _mapOrderToCartEntities(order);
      if (carts.isEmpty) {
        throw StateError('Mapped carts are empty');
      }
      emit(state.copyWith(
        isReorderLoading: false,
        reorderCartEntities: carts,
      ));
      event.onSuccess?.call(carts);
    } catch (e, st) {
      LogUtils.e('[OrderDetail] Reorder error: $e\n$st');
      emit(state.copyWith(
        isReorderLoading: false,
        reorderCartEntities: const [],
      ));
      event.onFailure?.call(e);
    }
  }

  Future<List<CartEntity>> _mapOrderToCartEntities(OrderEntity order) async {
    if (order.type == CartType.combo) {
      return _mapComboOrder(order);
    }
    return _mapPackageOrder(order);
  }

  Future<List<CartEntity>> _mapPackageOrder(OrderEntity order) async {
    final services = order.services ?? [];
    if (services.isEmpty) return const [];

    final Map<String, List<OrderPackageServiceEntity>> grouped = {};
    for (final service in services) {
      final packageId = service.service?.packageId;
      if (packageId == null) continue;
      grouped.putIfAbsent(packageId, () => []).add(service);
    }

    AddressEntity? address = await _resolveAndPersistAddress(order.address);
    double? lat = address?.latitude;
    double? lon = address?.longitude;
    if (!_isValidCoord(lat, lon)) {
      lat = null;
      lon = null;
    }

    List<ExpertiseTechnicianDistanceEntity> technicians = const [];
    try {
      technicians = await fetchTechniciansWithDistance.exec(
        currentLat: lat,
        currentLon: lon,
      );
    } catch (e) {
      LogUtils.w('[OrderDetail] Fetch technicians failed: $e');
    }
    final techMap = {
      for (final tech in technicians) tech.technician.id: tech,
    };

    final List<CartEntity> carts = [];
    for (final entry in grouped.entries) {
      final packageId = entry.key;
      fetchPackageDetail.setParams(packageId);
      final packageDetail = await fetchPackageDetail.exec();
      final cart = _buildPackageCartEntity(
        packageDetail: packageDetail,
        orderServices: entry.value,
        technicianMap: techMap,
      );
      if (cart != null) {
        carts.add(cart);
      }
    }
    return carts;
  }

  List<CartEntity> _mapComboOrder(OrderEntity order) {
    final combo = order.combo;
    if (combo == null) return const [];
    final items = combo.packages
        .map(
          (pkg) => CartItemEntity(
            id: pkg.id,
            thumbnail: pkg.thumbnail,
            title: pkg.title,
            price: pkg.price,
            discount: pkg.discount,
            numberUse: pkg.numberUse,
            giveMore: pkg.giveMore,
            isSelected: true,
            selectedOptions: const [],
          ),
        )
        .toList();
    return [
      CartEntity(
        id: combo.id,
        serviceId: combo.id,
        title: combo.title,
        thumbnail: combo.thumbnail,
        type: CartType.combo,
        items: items,
        surcharges: combo.surcharges,
        usageTime: combo.usageTime,
      ),
    ];
  }

  CartEntity? _buildPackageCartEntity({
    required ServiceEntity packageDetail,
    required List<OrderPackageServiceEntity> orderServices,
    required Map<String, ExpertiseTechnicianDistanceEntity> technicianMap,
  }) {
    final packageServices = {
      for (final service in packageDetail.packages) service.id: service,
    };
    final uuid = const Uuid();
    final List<CartItemEntity> items = [];
    for (final orderService in orderServices) {
      final serviceId = orderService.service?.id;
      if (serviceId == null) continue;
      final packageService = packageServices[serviceId];
      final serviceTitle =
          packageService?.title ?? orderService.service?.title ?? '';
      final serviceThumbnail =
          packageService?.thumbnail ?? orderService.service?.thumbnail;

      final optionLookup = {
        for (final option in (packageService?.options ?? [])) option.id: option,
      };

      final List<CartItemOptionEntity> selectedOptions = [];
      for (final orderOption in orderService.serviceTypes) {
        final optionId = orderOption.serviceOption?.id;
        final sourceOption = optionId != null ? optionLookup[optionId] : null;
        final baseOption = sourceOption ?? orderOption.serviceOption;
        if (baseOption == null) continue;

        final technicians = _mapTechnicians(
          orderOption.orderTechnicians,
          technicianMap,
        );
        final copies = orderOption.quantity <= 0 ? 1 : orderOption.quantity;
        final scheduleLocal = orderOption.schedule?.toLocal();
        final normalizedDate = scheduleLocal == null
            ? null
            : DateTime(
                scheduleLocal.year, scheduleLocal.month, scheduleLocal.day);
        final normalizedTime = _normalizeTime(
          orderOption.serveTime ??
              (scheduleLocal != null ? _formatTime(scheduleLocal) : null),
        );
        for (int idx = 0; idx < copies; idx++) {
          final assignedTech =
              idx < technicians.length ? technicians[idx] : null;
          final option = CartItemOptionEntity(
            uuid: uuid.v4(),
            id: baseOption.id,
            title: baseOption.title,
            price: baseOption.price,
            discount: baseOption.discount,
            numOfOption: 1,
            isSelected: true,
            date: normalizedDate,
            time: normalizedTime,
            timeSurcharge: -1,
            distanceSurcharge: -1,
            technicians: assignedTech == null ? [] : [assignedTech],
          );
          selectedOptions.add(option);
        }
      }

      if (selectedOptions.isEmpty) continue;

      items.add(
        CartItemEntity(
          id: serviceId,
          thumbnail: serviceThumbnail,
          title: serviceTitle,
          selectedOptions: selectedOptions,
          price: packageService?.price ?? 0,
          discount: packageService?.discount ?? 0,
          numberUse: 0,
          giveMore: 0,
          isSelected: true,
        ),
      );
    }

    if (items.isEmpty) return null;
    return CartEntity(
      id: packageDetail.id,
      serviceId: packageDetail.id,
      title: packageDetail.title,
      thumbnail: packageDetail.thumbnail,
      type: CartType.package,
      items: items,
      surcharges: packageDetail.surcharges,
      usageTime: packageDetail.usageTime,
    );
  }

  List<ExpertiseTechnicianDistanceEntity> _mapTechnicians(
    List<OrderTechnicianEntity> orderTechnicians,
    Map<String, ExpertiseTechnicianDistanceEntity> technicianMap,
  ) {
    final List<ExpertiseTechnicianDistanceEntity> result = [];
    for (final orderTech in orderTechnicians) {
      final technician = orderTech.technician;
      final techId = technician?.id;
      if (techId == null) continue;
      final matched = technicianMap[techId];
      if (matched != null) {
        result.add(_cloneTechnician(matched));
      } else if (technician != null) {
        result.add(_fromTechnician(technician));
      }
    }
    return result;
  }

  Future<AddressEntity?> _resolveAndPersistAddress(AddressEntity? a) async {
    if (a == null) return null;
    final lat = a.latitude;
    final lon = a.longitude;
    final text = a.address;
    if (_isValidCoord(lat, lon)) return a;
    if (text == null || text.trim().isEmpty) return a;
    try {
      final geo = await forwardGeocodeAddress.exec(text.trim());
      final gLat = geo?.latitude;
      final gLon = geo?.longitude;
      if (!_isValidCoord(gLat, gLon)) return a;
      updateAddress.setParams(UpdateAddressParams(
        id: a.id,
        latitude: gLat!,
        longitude: gLon!,
      ));
      final updated = await updateAddress.exec();
      return updated;
    } catch (_) {
      return a;
    }
  }

  bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat == 0 || lon == 0) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  ExpertiseTechnicianDistanceEntity _cloneTechnician(
    ExpertiseTechnicianDistanceEntity source,
  ) {
    return ExpertiseTechnicianDistanceEntity(
      id: source.id,
      technician: source.technician,
      updatedAt: source.updatedAt,
      createdAt: source.createdAt,
      distanceString: source.distanceString,
      totalComment: source.totalComment,
      distance: source.distance,
      unit: source.unit,
    );
  }

  ExpertiseTechnicianDistanceEntity _fromTechnician(
    TechnicianEntity technician,
  ) {
    final now = DateTime.now();
    return ExpertiseTechnicianDistanceEntity(
      id: technician.id,
      technician: technician,
      updatedAt: now,
      createdAt: now,
      distanceString: '',
      totalComment: 0,
      distance: 0,
      unit: '',
    );
  }

  String? _normalizeTime(String? serveTime) {
    if (serveTime == null) return null;
    final trimmed = serveTime.trim();
    if (trimmed.isEmpty) return null;
    final parsed = DateTime.tryParse(trimmed);
    if (parsed != null) {
      final h = parsed.hour.toString().padLeft(2, '0');
      final m = parsed.minute.toString().padLeft(2, '0');
      return '$h:$m';
    }
    final hhmm = RegExp(r'^(\d{1,2})[:hH](\d{1,2})$').firstMatch(trimmed);
    if (hhmm != null) {
      final h = int.tryParse(hhmm.group(1) ?? '') ?? 0;
      final m = int.tryParse(hhmm.group(2) ?? '') ?? 0;
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
    }
    if (trimmed.length >= 5 && trimmed[2] == ':') {
      return trimmed.substring(0, 5);
    }
    return trimmed;
  }

  String _formatTime(DateTime dateTime) {
    final h = dateTime.hour.toString().padLeft(2, '0');
    final m = dateTime.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
