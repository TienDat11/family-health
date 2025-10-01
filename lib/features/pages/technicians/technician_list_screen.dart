import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/technicians/widget/expertise_technician_list_content_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/pages/technicians/bloc/technician_list_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';

@RoutePage()
class ExpertiseTechnicianListScreen extends StatefulWidget {
  const ExpertiseTechnicianListScreen({super.key});

  @override
  State<ExpertiseTechnicianListScreen> createState() =>
      _ExpertiseTechnicianListScreenState();
}

class _ExpertiseTechnicianListScreenState
    extends State<ExpertiseTechnicianListScreen> {
  late ExpertiseTechnicianListBloc _bloc;
  HomeBloc? _homeBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ExpertiseTechnicianListBloc>();
    try {
      if (featureLocator.isRegistered<HomeBloc>()) {
        _homeBloc = featureLocator.get<HomeBloc>();
      }
    } catch (_) {
      _homeBloc = null;
    }
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final hs = _homeBloc?.state;
      _bloc.add(InitialExpertiseTechnicianListEvent(
        initialLat: hs?.currentLat,
        initialLon: hs?.currentLon,
        initialAddress: hs?.currentAddressText ?? hs?.defaultAddress?.address,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: "Danh sách kỹ thuật viên",
      ),
      body: Column(
        children: [
          SizedBox(height: UISizes.height.h8),
          FilterSearchWidget(
            onFilterPressed: () {},
            onSearchPressed: (value) {
              _bloc.add(SearchExpertiseTechnicianEvent(search: value));
            },
            onReset: () {
              _bloc.add(SearchExpertiseTechnicianEvent(search: ""));
            },
          ),
          BlocSelector<ExpertiseTechnicianListBloc,
              ExpertiseTechnicianListState, TechnicianMode>(
            selector: (state) => state.tabSelected,
            builder: (_, tabSelected) {
              return TabBarWidget<TechnicianMode>(
                selected: tabSelected,
                tabItems: TechnicianMode.values,
                onChanged: (newValue) {
                  _bloc.add(TabChangedEvent(newValue: newValue));
                },
              );
            },
          ),
          if (_homeBloc != null)
            BlocSelector<HomeBloc, HomeState, String?>(
              bloc: _homeBloc,
              selector: (state) =>
                  state.currentAddressText ?? state.defaultAddress?.address,
              builder: (_, addressText) {
                if (addressText == null) {
                  return SizedBox(height: UISizes.height.h16);
                }
                return Container(
                  margin: EdgeInsets.symmetric(vertical: UISizes.height.h16),
                  padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: UIText(
                          title: addressText,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      // SizedBox(width: UISizes.width.w12),
                      // GestureDetector(
                      //   onTap: () {},
                      //   child: SizedBox(
                      //     width: UISizes.square.r16,
                      //     height: UISizes.square.r16,
                      //     child: SvgPicture.asset(
                      //       UISvgs.editSvg,
                      //       colorFilter: ColorFilter.mode(
                      //         UIColors.primary,
                      //         BlendMode.srcIn,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                );
              },
            )
          else
            SizedBox(height: UISizes.height.h16),
          Expanded(
            child: ExpertiseTechnicianListContentWidget(
              onRefresh: () async {
                _bloc.add(RefreshExpertiseTechnicianListEvent());
              },
              onItemPressed: _onTechnicianItemPressed,
            ),
          ),
        ],
      ),
    );
  }

  void _onTechnicianItemPressed(String expertiseId) {
    context.router.push(TechnicianDetailRoute(expertiseId: expertiseId));
  }
}
