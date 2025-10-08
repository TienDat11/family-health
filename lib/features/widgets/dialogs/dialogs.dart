import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/core/app_bloc_builder.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/district_model.dart';
import 'package:glasses/data/models/province_model.dart';
import 'package:glasses/data/models/ward_model.dart';
import 'package:glasses/domain/domain_locator.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/domain/entities/user_qr_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/province_repository.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart' as home;
import 'package:glasses/features/pages/combo-detail/bloc/combo_detail_bloc.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/pages/profile-address/bloc/address_created_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_promotion_widget.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/realtime/realtime_bloc.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder/widgets/technician_order_item.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/payment_voucher_dialog_bloc.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/textfields/ui_search_text_field.dart';
import 'package:glasses/features/widgets/vouchers/vouchers.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:uuid/uuid.dart';
import 'package:geocoding/geocoding.dart' as geocoding;



part 'skip_dialog.dart';
part 'wrong_otp_dialog.dart';
part 'succeed_reset_password_dialog.dart';
part 'order_cancel_request_dialog.dart';
part 'order_cancel_form_dialog.dart';
part 'order_cancel_completed_dialog.dart';
part 'cart_service_item_select_package_dialog.dart';
part 'cart_service_item_select_time_dialog.dart';
part 'cart_service_item_select_technician_dialog.dart';
part 'payment_method_add_dialog.dart';
part 'payment_voucher_dialog.dart';
part 'payment_confirm_dialog.dart';
part 'payment_address_add_dialog.dart';
part 'voucher_detail_dialog.dart';
part 'payment_deposit_dialog.dart';
part 'confirm_delete_conversation_dialog.dart';
part 'address_delete_confirm_dialog.dart';
part 'profile_edit_success_dialog.dart';
part 'profile_change_password_failure_dialog.dart';
part 'family_wallet_confirm_dialog.dart';
part 'service_cancel_favorite_dialog.dart';
part 'technician_cancel_favorite_dialog.dart';
part 'change_current_address_dialog.dart';
part 'profile_change_password_success_dialog.dart';
part 'choose_combo_package_dialog.dart';
part 'datetime_picker_dialog.dart';
part 'address_dialog.dart';
part 'service_registration_success_dialog.dart';
part 'hour_picker_dialog.dart';
part 'minute_picker_dialog.dart';
part 'logout_confirm_dialog.dart';
part 'withdrawl_confirm_dialog.dart';
part 'technician_cancel_order_dialog.dart';
part 'technician_cancel_ongoing_order_dialog.dart';
part 'technician_succeed_ongoing_order_dialog.dart';
part 'technician_confirm_order_dialog.dart';
part 'update_order_journey_dialog.dart';
part 'technician_cancel_order_form_dialog.dart';
part 'accumulate_list_filter_dialog.dart';
part 'complain_success_dialog.dart';
part 'wait_payment_confirm_dialog.dart';
part 'user_profile_dialog.dart';
part 'upgrade_account_confirm_dialog.dart';
part 'upgrade_account_failure_dialog.dart';
part 'technician_location_permission_dialog.dart';
part 'cart_service_item_select_time_dialog_v2.dart';
part 'cart_service_item_select_technician_dialog_v2.dart';
part 'cart_service_item_quick_edit_dialog.dart';
part 'payment_address_first_time_dialog.dart';
part 'address_dialog_reload_delegate.dart';
part 'technician_new_orders_dialog.dart';

enum BookingFlowMode { addToCart, purchase }
abstract class BaseDialog {
  late BuildContext contextParent;
  bool _onShownCalled = false;

  void initialize({required BuildContext context}) {
    contextParent = context;
  }

  Dialog build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: headerBuilder(context),
            ),
            contentBuilder(context),
          ],
        ),
      ),
    );
  }

  @protected
  void onShown(BuildContext context) {}

  Widget headerBuilder(BuildContext context) => const SizedBox.shrink();
  Widget contentBuilder(BuildContext context) => const SizedBox.shrink();

  Future<dynamic> show({bool useRootNavigator = false}) {
    return showDialog(
      barrierDismissible: false,
      context: contextParent,
      useRootNavigator: useRootNavigator,
      builder: (context) {
        if (!_onShownCalled) {
          _onShownCalled = true;
          WidgetsBinding.instance.addPostFrameCallback((_) => onShown(context));
        }
        return build(context);
      },
    );
  }
}

