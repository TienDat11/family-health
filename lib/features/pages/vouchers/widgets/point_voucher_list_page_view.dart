import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';

class PointVoucherListPageView extends StatefulWidget {
  final VoucherListBloc bloc;

  const PointVoucherListPageView({
    super.key,
    required this.bloc,
  });

  @override
  State<PointVoucherListPageView> createState() =>
      _PointVoucherListPageViewState();
}

class _PointVoucherListPageViewState extends State<PointVoucherListPageView> {
  // Scroll controller to detect end of the list
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final ScrollPosition position = _scrollController.position;
      if (position.pixels >= position.maxScrollExtent - Constants.kThreshold) {
        // widget.bloc.add(LoadMoreSinglePackageList());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<VoucherListBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: UISizes.height.h196,
            width: double.infinity,
            borderRadius: UISizes.square.r16,
          );
        },
        itemCount: 10,
      );
    }

    return const SizedBox.shrink();

    // return BlocSelector<ServiceListBloc, ServiceListState,
    //     List<ServiceListEntity>>(
    //   selector: (state) => state.packages,
    //   builder: (_, packages) {
    //     if (packages.isEmpty) {
    //       return SinglePackageEmptyList(
    //         onRefresh: widget.onSinglePackageRefresh,
    //       );
    //     }
    //     return _buildSinglePackagePage(
    //       onClicked: widget.onPackageClicked,
    //       entities: PackageUtils.parseServiceRowList(entities: packages),
    //     );
    //   },
    // );
  }

  // Widget _buildSinglePackagePage({
  //   required OnServiceItemClick? onClicked,
  //   required List<ServiceListRowEntity> entities,
  // }) {
  //   return ListView.separated(
  //     controller: _scrollController,
  //     padding: EdgeInsets.all(UISizes.square.r16),
  //     separatorBuilder: (_, __) {
  //       return SizedBox(height: UISizes.height.h12);
  //     },
  //     itemBuilder: (_, idx) {
  //       if (idx == entities.length) {
  //         // Last item: Load more indicator
  //         return BlocSelector<ServiceListBloc, ServiceListState, bool>(
  //           selector: (state) => state.hasPackageReachedEnd,
  //           builder: (_, hasReachedEnd) {
  //             if (!hasReachedEnd) {
  //               return Row(children: [
  //                 Flexible(
  //                   child: LoadingSkeleton(
  //                     height: UISizes.height.h196,
  //                     width: double.infinity,
  //                     borderRadius: UISizes.square.r16,
  //                   ),
  //                 ),
  //                 SizedBox(width: UISizes.width.w12),
  //                 Flexible(
  //                   child: LoadingSkeleton(
  //                     height: UISizes.height.h196,
  //                     width: double.infinity,
  //                     borderRadius: UISizes.square.r16,
  //                   ),
  //                 ),
  //               ]);
  //             } else {
  //               return const SizedBox.shrink();
  //             }
  //           },
  //         );
  //       }
  //     },
  //     itemCount: entities.length,
  //   );
  // }
}
