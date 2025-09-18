import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/techpages/techhome/widgets/technician_feature_widget.dart';
import 'package:glasses/features/techpages/techhome/widgets/technician_receive_tour_card.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/common_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class TechnicianHomeScreen extends StatefulWidget {
  const TechnicianHomeScreen({super.key});

  @override
  State<TechnicianHomeScreen> createState() => _TechnicianHomeScreenState();
}

class _TechnicianHomeScreenState extends State<TechnicianHomeScreen> {
  late TechnicianHomeBloc _bloc;
  late ProfileBloc _profileBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianHomeBloc>();
    _profileBloc = featureLocator.get<ProfileBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialTechnicianHomeEvent());
      _profileBloc.add(ProfileEventInitialize(onProfileSuccess: (isOff) {
        if (isOff) return;
        _bloc.add(TechnicianUpdateLocationEvent());
      }));
    });
  }

  void openNotificationScreen() {
    context.router.navigate(const TechnicianNotificationRoute());
  }

  void openManagementScreen(TechnicianManagementType type) {
    if (type == TechnicianManagementType.order) {
      context.router.navigate(const TechnicianOrderRoute());
      return;
    }
    if (type == TechnicianManagementType.review) {
      context.router.navigate(const TechnicianReviewManagementRoute());
      return;
    }
    if (type == TechnicianManagementType.complaint) {
      context.router.navigate(const TechnicianComplainManagementRoute());
      return;
    }
    if (type == TechnicianManagementType.wallet) {
      context.router.navigate(const WalletListManagementRoute());
      return;
    }
    if (type == TechnicianManagementType.statistic) {
      context.router.navigate(const TechnicianStatisticRoute());
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BlocConsumer<TechnicianHomeBloc, TechnicianHomeState>(
        listener: (context, state) => state.isInitialLoading,
        builder: (_, state) {
          return CommonHeader<TechnicianHomeBloc>(
            profile: state.profile,
            accumulate: state.accumulate,
            onOpenNotification: openNotificationScreen,
          );
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(UISizes.square.r16),
              child: BlocListener<TechnicianHomeBloc, TechnicianHomeState>(
                listenWhen: (p, c) => p.toast != c.toast && c.toast != null,
                listener: (ctx, s) => ToastUtils.show(ctx, message: s.toast!),
                child: const TechnicianReceiveTourCard(),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: UIText(
                title: context.familyHealthPartner,
                titleSize: UISizes.font.sp12,
                titleColor: UIColors.primaryColor,
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: UISizes.height.h8)),
          SliverPadding(
            padding: EdgeInsets.all(UISizes.square.r8),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: UISizes.height.h154 + UISizes.height.h16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final type = TechnicianManagementType.values[index];

                  if (type == TechnicianManagementType.order) {
                    return BlocSelector<TechnicianHomeBloc, TechnicianHomeState,
                        int>(
                      selector: (b) => b.orders.length,
                      builder: (_, numOfOrders) => TechnicianFeatureWidget(
                        type: type,
                        onPressed: openManagementScreen,
                        numOfItems: numOfOrders,
                      ),
                    );
                  }
                  return TechnicianFeatureWidget(
                    type: type,
                    onPressed: openManagementScreen,
                    numOfItems: 0,
                  );
                },
                childCount: TechnicianManagementType.values.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
