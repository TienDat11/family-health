import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/pages/technician-detail/widget/service_packages_widget.dart';

class TechnicianDetailServicesWidget extends StatelessWidget {
  final TechnicianDetailBloc bloc;
  const TechnicianDetailServicesWidget({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<TechnicianDetailBloc, bool>(
      (bloc) => bloc.state.isInitialLoading,
    );

    if (isLoading) {
      return const SizedBox.shrink();
    }

    return BlocSelector<TechnicianDetailBloc, TechnicianDetailState,
        List<PackageServiceEntity>>(
      selector: (state) => state.services,
      builder: (_, packages) {
        return ServicePackagesWidget(
          bloc: bloc,
          selectedPackages: packages,
        );
      },
    );
  }
}
