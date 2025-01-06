import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_swipe_action_cell/core/cell.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/carts/ui_cart_combo_service_item.dart';
import 'package:glasses/features/widgets/carts/ui_cart_package_service_item.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

part 'ui_cart_package_item.dart';
part 'ui_cart_combo_item.dart';

mixin UICartPackageItemInterface {
  void onEditPressed(CartEntity cartEntity, CartItemEntity entity);
  void onOptionEditPressed(CartEntity cartEntity, CartItemEntity entity);
  void onDeletePressed(CartEntity entity);
  void onDeleteItemPressed(
    CartEntity cart,
    CartItemEntity entity,
    CartItemOptionEntity option,
  );
  void onItemSelected(
    CartItemEntity entity,
    CartItemOptionEntity option,
    bool newVal,
  );
  void onSelected(CartEntity entity, bool newVal);
}
