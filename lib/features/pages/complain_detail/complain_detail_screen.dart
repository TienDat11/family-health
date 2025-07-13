import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/complain_detail/bloc/complain_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'widgets/complain_detail_main_info.dart';
import 'widgets/complain_detail_timeline.dart';
import 'widgets/complain_detail_order_info.dart';
import 'widgets/complain_detail_request_info.dart';

@RoutePage()
class ComplainDetailScreen extends StatefulWidget {
  final String id;
  const ComplainDetailScreen({super.key, @PathParam('id') required this.id});

  @override
  State<ComplainDetailScreen> createState() => _ComplainDetailScreenState();
}

class _ComplainDetailScreenState extends State<ComplainDetailScreen> {
  late ComplainDetailBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<ComplainDetailBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(ComplainDetailStarted(widget.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: 'Chi tiết khiếu nại'),
      body: Container(
        decoration: BoxDecoration(color: UIColors.white),
        child: BlocBuilder<ComplainDetailBloc, ComplainDetailState>(
          builder: (context, state) {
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
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ComplainDetailTimeline(complain: state.complain!),
                  SizedBox(height: UISizes.height.h16),
                  ComplainDetailMainInfo(complain: state.complain!),
                  SizedBox(height: UISizes.height.h16),
                  ComplainDetailOrderInfo(complain: state.complain!),
                  SizedBox(height: UISizes.height.h16),
                  ComplainDetailRequestInfo(complain: state.complain!),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
