import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/complains/bloc/technician_complain_bloc.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/techpages/complains/widgets/technician_complain_item_widget.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/shared/ui_colors.dart';

@RoutePage()
class TechnicianComplainManagementScreen extends StatefulWidget {
  const TechnicianComplainManagementScreen({super.key});

  @override
  State<TechnicianComplainManagementScreen> createState() =>
      _TechnicianComplainManagementScreenState();
}

class _TechnicianComplainManagementScreenState
    extends State<TechnicianComplainManagementScreen> {
  late TechnicianComplainBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<TechnicianComplainBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(OnInitializeTechnicianComplains());
    });
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.complaintManagement),
      body: Container(
        child: Column(
          children: [
            FilterSearchWidget(
              onSearchPressed: (search) {
                _bloc.add(TechnicianComplainSearchEvent(search: search ?? ''));
              },
              onReset: () {
                _bloc.add(TechnicianComplainSearchEvent(search: ''));
              },
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(UISizes.width.w16, 0,
                    UISizes.width.w16, UISizes.height.h16),
                child: BlocBuilder<TechnicianComplainBloc,
                    TechnicianComplainState>(
                  builder: (context, state) {
                    if (state.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            UIText(
                              title: 'Có lỗi xảy ra',
                              titleColor: UIColors.red500,
                              titleSize: UISizes.font.sp16,
                            ),
                            SizedBox(height: UISizes.height.h8),
                            UIFullFillButton(
                              onPressed: () {
                                _bloc.add(FetchTechnicianComplains());
                              },
                              child: const UIText(title: 'Thử lại'),
                            ),
                          ],
                        ),
                      );
                    }

                    if (state.complains.isEmpty) {
                      return Center(
                        child: UIText(
                          title: 'Không có khiếu nại nào',
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp16,
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: state.complains.length,
                      separatorBuilder: (_, __) =>
                          SizedBox(height: UISizes.height.h12),
                      itemBuilder: (context, index) {
                        final complain =
                            state.complains[state.complains.length - index - 1];
                        return TechnicianComplainItemWidget(
                          complain: complain,
                          onDetail: () {
                            context.router.push(TechnicianComplainDetailRoute(
                                complainId: complain.id));
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
