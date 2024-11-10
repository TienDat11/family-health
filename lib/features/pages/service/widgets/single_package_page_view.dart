part of 'service_list_page_view.dart';

class SinglePackagePageView extends StatefulWidget {
  final ServiceListBloc bloc;
  final OnServiceItemClick? onPackageClicked;
  final RefreshCallback? onSinglePackageRefresh;

  const SinglePackagePageView({
    super.key,
    required this.bloc,
    this.onPackageClicked,
    this.onSinglePackageRefresh,
  });

  @override
  State<SinglePackagePageView> createState() => _SinglePackagePageViewState();
}

class _SinglePackagePageViewState extends State<SinglePackagePageView> {
  // Scroll controller to detect end of the list
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final ScrollPosition position = _scrollController.position;
      if (position.pixels >= position.maxScrollExtent - Constants.kThreshold) {
        widget.bloc.add(LoadMoreSinglePackageList());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<ServiceListBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemBuilder: (_, idx) {
          if (idx % 3 == 2) {
            return LoadingSkeleton(
              height: UISizes.height.h196,
              width: double.infinity,
              borderRadius: UISizes.square.r16,
            );
          }
          return Row(children: [
            Flexible(
              child: LoadingSkeleton(
                height: UISizes.height.h196,
                width: double.infinity,
                borderRadius: UISizes.square.r16,
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            Flexible(
              child: LoadingSkeleton(
                height: UISizes.height.h196,
                width: double.infinity,
                borderRadius: UISizes.square.r16,
              ),
            ),
          ]);
        },
        itemCount: 10,
      );
    }

    return BlocSelector<ServiceListBloc, ServiceListState,
        List<ServiceListEntity>>(
      selector: (state) => state.packages,
      builder: (_, packages) {
        if (packages.isEmpty) {
          return SinglePackageEmptyList(
            onRefresh: widget.onSinglePackageRefresh,
          );
        }
        return _buildSinglePackagePage(
          onClicked: widget.onPackageClicked,
          entities: PackageUtils.parseServiceRowList(entities: packages),
        );
      },
    );
  }

  Widget _buildSinglePackagePage({
    required OnServiceItemClick? onClicked,
    required List<ServiceListRowEntity> entities,
  }) {
    return ListView.separated(
      controller: _scrollController,
      padding: EdgeInsets.all(UISizes.square.r16),
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h12);
      },
      itemBuilder: (_, idx) {
        if (idx == entities.length) {
          // Last item: Load more indicator
          return BlocSelector<ServiceListBloc, ServiceListState, bool>(
            selector: (state) => state.hasPackageReachedEnd,
            builder: (_, hasReachedEnd) {
              if (!hasReachedEnd) {
                return Row(children: [
                  Flexible(
                    child: LoadingSkeleton(
                      height: UISizes.height.h196,
                      width: double.infinity,
                      borderRadius: UISizes.square.r16,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w12),
                  Flexible(
                    child: LoadingSkeleton(
                      height: UISizes.height.h196,
                      width: double.infinity,
                      borderRadius: UISizes.square.r16,
                    ),
                  ),
                ]);
              } else {
                return const SizedBox.shrink();
              }
            },
          );
        }

        if (entities.elementAt(idx).type == ServiceListType.full) {
          return UIServiceItem.full(
            onClicked: onClicked,
            entity: entities.elementAt(idx).first,
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: UIServiceItem.half(
                onClicked: onClicked,
                entity: entities.elementAt(idx).first,
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            Flexible(
              child: UIServiceItem.half(
                onClicked: onClicked,
                entity: entities.elementAt(idx).second!,
              ),
            ),
          ],
        );
      },
      itemCount: entities.length + 1,
    );
  }
}
