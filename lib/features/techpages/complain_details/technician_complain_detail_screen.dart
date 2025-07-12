import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/techpages/complain_details/widgets/technician_complain_detail_info.dart';
import 'package:glasses/features/techpages/complain_details/widgets/technician_complain_detail_solution.dart';
import 'package:glasses/features/techpages/complain_details/bloc/technician_complain_detail_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';

@RoutePage()
class TechnicianComplainDetailScreen extends StatefulWidget {
  final String complainId;
  const TechnicianComplainDetailScreen({Key? key, required this.complainId})
      : super(key: key);

  @override
  State<TechnicianComplainDetailScreen> createState() =>
      _TechnicianComplainDetailScreenState();
}

class _TechnicianComplainDetailScreenState
    extends State<TechnicianComplainDetailScreen> {
  late TechnicianComplainDetailBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<TechnicianComplainDetailBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(TechnicianComplainDetailStarted(widget.complainId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: 'Chi tiết khiếu nại'),
      body: Container(
        color: UIColors.white,
        child: StreamBuilder<TechnicianComplainDetailState>(
          stream: _bloc.stream,
          initialData: _bloc.state,
          builder: (context, snapshot) {
            final state = snapshot.data!;
            if (state.isInitialLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
              return Center(
                child: UIText(
                  title: state.errorMessage!,
                  titleColor: UIColors.red500,
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
              );
            }
            if (state.complain == null) {
              return const Center(
                child: UIText(title: 'Không tìm thấy thông tin khiếu nại'),
              );
            }
            return SingleChildScrollView(
              padding: EdgeInsets.all(UISizes.square.r16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TechnicianComplainDetailInfo(detail: state.complain!),
                  SizedBox(height: UISizes.height.h16),
                  ...(() {
                    final services = state.complain!.order?.services;
                    if (services != null && services.isNotEmpty) {
                      return [
                        ...services.map<Widget>((service) => UIOrderPackageItem(entity: service)),
                        SizedBox(height: UISizes.height.h12),
                      ];
                    } else {
                      return [
                        UIText(
                          title: 'Không có dịch vụ nào trong đơn hàng',
                          titleColor: UIColors.gray500,
                          titleSize: UISizes.font.sp13,
                        ),
                      ];
                    }
                  })(),
                  SizedBox(height: UISizes.height.h16),
                  if (state.complain!.plan != null)
                    TechnicianComplainDetailSolution(
                        solution: state.complain!.plan!),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
