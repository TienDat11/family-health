import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/cart/widgets/cart_bottom_bar.dart';
import 'package:glasses/features/pages/cart/widgets/cart_empty_list.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/carts/carts.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:uuid/uuid.dart';

@RoutePage()
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen>
    with
        CartBottomBarInterface,
        UICartPackageItemInterface,
        CartServiceItemSelectPackageDialogDelegate,
        CartServiceItemTimeDialogV2Delegate {
  late CartBloc _bloc;
  late CartServiceItemEditBloc _cartServiceItemEditBloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<CartBloc>();
    _cartServiceItemEditBloc = featureLocator.get<CartServiceItemEditBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.cart),
      body: Column(
        children: [
          Expanded(
            child: BlocSelector<CartBloc, CartState, List<CartEntity>>(
              selector: (state) => state.entities,
              builder: (_, entities) {
                if (entities.isEmpty) {
                  return const CartEmptyList();
                }
                return ListView.separated(
                  padding: EdgeInsets.all(UISizes.square.r16),
                  itemBuilder: (_, idx) {
                    final entity = entities.elementAt(idx);
                     if (entity.type == CartType.combo) {
                       return UiCartComboItem(
                         key: ValueKey(entity.id),
                         entity: entity,
                        onEditPressed: (item) {
                          onEditPressed.call(entity, item);
                        },
                        onSelected: onSelected,
                        onItemSelected: onItemSelected,
                        onDeletePressed: onDeletePressed,
                      );
                    }
                     if (entity.type == CartType.package) {
                       return UICartPackageItem(
                         key: ValueKey(entity.id),
                         entity: entity,
                        onEditPressed: (item) {
                          onEditPressed.call(entity, item);
                        },
                        onOptionEditPressed: (item) {
                          onOptionEditPressed.call(entity, item);
                        },
                        onDeletePressed: onDeletePressed,
                        onDeleteItemPressed: onDeleteItemPressed,
                        onSelected: onSelected,
                        onItemSelected: onItemSelected,
                      );
                    }
                    return const SizedBox.shrink();
                  },
                  separatorBuilder: (_, __) {
                    return SizedBox(height: UISizes.square.r16);
                  },
                  itemCount: entities.length,
                );
              },
            ),
          ),
          CartBottomBar(pay: pay),
        ],
      ),
    );
  }

  @override
  void pay() {
    int totalServices = 0;
    for (final e in _bloc.state.entities) {
      if (e.type == CartType.package) {
        totalServices += e.items
            .expand((i) => i.selectedOptions)
            .where((o) => o.isSelected)
            .length;
      } else {
        totalServices += e.items.where((i) => i.isSelected).length;
      }
    }
    if (totalServices == 0) {
      ToastUtils.show(
        context,
        message:
            "Vui lòng chọn ít nhất một dịch vụ trước khi sang bước thanh toán!",
      );
      return;
    }

    final selectedOptions = <CartItemOptionEntity>[];
    for (final e in _bloc.state.entities) {
      if (e.type == CartType.package) {
        for (final i in e.items) {
          selectedOptions.addAll(i.selectedOptions.where((o) => o.isSelected));
        }
      } else {
        for (final i in e.items.where((i) => i.isSelected)) {
          selectedOptions.addAll(i.selectedOptions.where((o) => o.isSelected));
        }
      }
    }
    final technicianSlots = <String, List<DateTime>>{};
    for (final option in selectedOptions) {
      if (option.technicians != null) {
        for (final tech in option.technicians!) {
          final key = '${tech.technician.id}_${option.date}_${option.time}';
          technicianSlots.putIfAbsent(key, () => []).add(option.date ?? DateTime.now());
        }
      }
    }
    for (final slots in technicianSlots.values) {
      if (slots.length > 1) {
        ToastUtils.show(
          context,
          message: "Không thể chọn nhiều dịch vụ với cùng kỹ thuật viên tại cùng thời điểm!",
        );
        return;
      }
    }

    final filtered = <CartEntity>[];
    for (final e in _bloc.state.entities) {
      if (e.type == CartType.package) {
        final newItems = <CartItemEntity>[];
        for (final i in e.items) {
          final pickedOpts =
              i.selectedOptions.where((o) => o.isSelected).toList();
          if (pickedOpts.isNotEmpty) {
            newItems.add(CartItemEntity(
              id: i.id,
              title: i.title,
              thumbnail: i.thumbnail,
              price: i.price,
              discount: i.discount,
              numberUse: i.numberUse,
              giveMore: i.giveMore,
              isSelected: true,
              selectedOptions: pickedOpts,
            ));
          }
        }
        if (newItems.isNotEmpty) {
          filtered.add(CartEntity(
            id: e.id,
            serviceId: e.serviceId,
            title: e.title,
            thumbnail: e.thumbnail,
            type: e.type,
            items: newItems,
            surcharges: e.surcharges,
            usageTime: e.usageTime,
            orderMonthComboId: e.orderMonthComboId,
            comboOptionMaxById: e.comboOptionMaxById,
          ));
        }
      } else {
        final picked = e.items.where((i) => i.isSelected).toList();
        if (picked.isNotEmpty) {
          filtered.add(CartEntity(
            id: e.id,
            serviceId: e.serviceId,
            title: e.title,
            thumbnail: e.thumbnail,
            type: e.type,
            items: picked,
            surcharges: e.surcharges,
            usageTime: e.usageTime,
            orderMonthComboId: e.orderMonthComboId,
            comboOptionMaxById: e.comboOptionMaxById,
          ));
        }
      }
    }

    context.router.push(PaymentRoute(entities: filtered));
  }

  @override
  void onOptionEditPressed(CartEntity cartEntity, CartItemEntity entity) async {
    // LƯU Ý: CartServiceItemQuickEditDialog chưa được cung cấp.
    // Giả sử nó cũng cần CartServiceItemEditBloc.
    // Vui lòng truyền `bloc: _cartServiceItemEditBloc` cho nó.
    final dlg = CartServiceItemQuickEditDialog(
      cartEntity: cartEntity,
      entity: entity,
      onApply: (editedItem, options) {
        editedItem.selectedOptions = options;
        _bloc.add(UpdateCartItemEvent(entity: editedItem));
      },
    )..initialize(context: context);
    await dlg.show();
  }

  @override
  void onEditPressed(CartEntity cartEntity, CartItemEntity entity) async {
    _cartServiceItemEditBloc.add(CartServiceItemClearEvent());
    final cartPackages = CartServiceItemSelectPackageDialog(
      entity: entity,
      bloc: _cartServiceItemEditBloc,
    )
      ..initialize(context: context)
      ..delegate = this;

    final result = await cartPackages.show();
    if (result) {
      final cartTimes = CartServiceItemSelectTimeDialogV2(
        cartEntity: cartEntity,
        entity: entity,
        bloc: _cartServiceItemEditBloc,
        flowMode: BookingFlowMode.purchase, // Hoặc chế độ phù hợp khác
      )
        ..initialize(context: context)
        ..delegate = this;
      await cartTimes.show();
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
    _bloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {
    entity.selectedOptions = options;
    _bloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onItemSelected(
    CartItemEntity entity,
    CartItemOptionEntity option,
    bool newVal,
  ) {
    option.isSelected = newVal;
    final idx = entity.selectedOptions.indexWhere((o) => o.uuid == option.uuid);
    entity.selectedOptions[idx] = option;
    _bloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onSelected(CartEntity entity, bool newVal) {
    if (entity.type == CartType.combo) {
      for (var e in entity.items) {
        e.isSelected = newVal;
      }
      _bloc.add(UpdateCartEvent(entity: entity));
    } else {
      for (var e in entity.items) {
        for (var o in e.selectedOptions) {
          o.isSelected = newVal;
        }
        _bloc.add(UpdateCartItemEvent(entity: e));
      }
    }
  }

  @override
  void onDeletePressed(CartEntity entity) {
    _bloc.add(DeleteFromCartEvent(
      entity: entity,
    ));
  }

  @override
  void onDeleteItemPressed(
    CartEntity cart,
    CartItemEntity entity,
    CartItemOptionEntity option,
  ) {
    _bloc.add(DeleteItemFromCartEvent(
      cartEntity: cart,
      cartItemEntity: entity,
      option: option,
    ));
  }
}
