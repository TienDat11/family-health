import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/cart/widgets/cart_bottom_bar.dart';
import 'package:glasses/features/pages/cart/widgets/cart_empty_list.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/carts/carts.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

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
        CartServiceItemEditDialogDelegate {
  late CartBloc _bloc;
  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<CartBloc>();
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
                        entity: entity,
                        onEditPressed: onEditPressed,
                        onSelected: onSelected,
                        onItemSelected: onItemSelected,
                        onDeletePressed: onDeletePressed,
                        onDeleteItemPressed: onDeleteItemPressed,
                      );
                    }
                    if (entity.type == CartType.package) {
                      return UICartPackageItem(
                        entity: entity,
                        onEditPressed: onEditPressed,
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
    for (var e in _bloc.state.entities) {
      totalServices += e.items.where((e) {
        return e.isSelected;
      }).length;
    }
    if (totalServices == 0) {
      ToastUtils.show(
        context,
        message:
            "Vui lòng chọn ít nhất một dịch vụ trước khi sang bước thanh toán!",
      );
      return;
    }
    context.router.push(const PaymentRoute());
  }

  @override
  void onEditPressed(CartItemEntity entity) {
    CartServiceItemEditDialog(entity: entity)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onConfirm({
    required CartItemEntity entity,
    required CartItemOptionEntity bookingOption,
    required int numOfOption,
    required DateTime bookingTime,
    required TechnicianEntity bookingTechnician,
  }) {
    entity.bookingTime = bookingTime;
    entity.technician = bookingTechnician;
    entity.option = bookingOption;
    entity.numOfOption = numOfOption;
    _bloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onItemSelected(CartItemEntity entity, bool newVal) {
    entity.isSelected = newVal;
    _bloc.add(UpdateCartItemEvent(entity: entity));
  }

  @override
  void onSelected(CartEntity entity, bool newVal) {
    for (var e in entity.items) {
      e.isSelected = newVal;
      _bloc.add(UpdateCartItemEvent(entity: e));
    }
  }

  @override
  void onDeletePressed(CartEntity entity) {
    _bloc.add(DeleteFromCartEvent(
      entity: entity,
    ));
  }

  @override
  void onDeleteItemPressed(CartEntity cart, CartItemEntity entity) {
    _bloc.add(DeleteItemFromCartEvent(
      cartEntity: cart,
      cartItemEntity: entity,
    ));
  }
}
