import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/complains/bloc/technician_complain_bloc.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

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
    _bloc = featureLocator.get();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(OnInitializeTechnicianComplains());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.complaintManagement),
      body: Container(
        child: Column(
          children: [
            FilterSearchWidget(),
          ],
        ),
      ),
    );
  }
}
