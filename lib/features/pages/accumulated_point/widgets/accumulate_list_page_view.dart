import 'package:flutter/material.dart';
import 'package:glasses/features/pages/accumulated_point/bloc/accumulate_point_bloc.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_histories_widget.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_information_widget.dart';

class AccumulateListPageView extends StatelessWidget {
  final TabController tabController;
  final AccumulatePointBloc bloc;

  const AccumulateListPageView({
    super.key,
    required this.bloc,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          AccumulateInformationWidget(bloc: bloc),
          AccumulateHistoriesWidget(bloc: bloc),
        ],
      ),
    );
  }
}
