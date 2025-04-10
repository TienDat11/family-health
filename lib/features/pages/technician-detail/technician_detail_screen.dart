import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/cart/widgets/cart_bottom_bar.dart';
import 'package:glasses/features/pages/main/main_screen.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_detail_footer_widget.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/pages/technician-detail/widget/technician_detail_footer_widget.dart';
import 'package:glasses/features/pages/technician-detail/widget/technician_detail_info_widget.dart';
import 'package:glasses/features/pages/technician-detail/widget/technician_detail_services_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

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
    with DialogLoginMixin {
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

  void addComboToCart(ServiceEntity entity) {
    if (_storage.getAccessToken().isNullOrEmpty) {
      requestLogin();
      return;
    }
    // if (_bloc.state.selectedPackages.isEmpty) {
    //   ToastUtils.show(context, message: context.pleaseSelectService);
    //   return;
    // }
    // _cartBloc.add(AddToCartEvent(
    //   entity: entity,
    //   items: _bloc.state.selectedPackages,
    //   onSuccess: () {
    //     ToastUtils.show(
    //       context,
    //       title: context.addToCartSuccessful,
    //       message: context.addToCartMessage(entity.title.toUpperCase()),
    //       bgColor: UIColors.green300,
    //       prColor: UIColors.green500,
    //     );
    //   },
    //   onFailure: () {
    //     ToastUtils.show(
    //       context,
    //       title: context.addToCartSuccessful,
    //       message: context.updateCartMessage(entity.title.toUpperCase()),
    //       bgColor: UIColors.orange300,
    //       prColor: UIColors.orange500,
    //     );
    //   },
    // ));
  }
}
