import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/service/bloc/service_list_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/services/services.dart';

@RoutePage()
class ServiceListScreen extends StatefulWidget {
  const ServiceListScreen({super.key});

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

class _ServiceListScreenState extends State<ServiceListScreen> {
  late ServiceListBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ServiceListBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: TitleHeader(title: context.service),
      body: ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemBuilder: (_, idx) {
          return SizedBox(height: UISizes.height.h12);
          // if (idx % 3 == 0) {
          //   return const UIServiceItem.full();
          // }
          // return Row(children: [
          //   const Flexible(child: UIServiceItem.half()),
          //   SizedBox(width: UISizes.width.w12),
          //   const Flexible(child: UIServiceItem.half()),
          // ]);
        },
        itemCount: 16,
      ),
    );
  }
}
