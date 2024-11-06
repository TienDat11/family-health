part of 'service_list_page_view.dart';

class ComboPackagePageView extends StatefulWidget {
  final ServiceListBloc bloc;
  final OnComboItemClick? onComboClicked;
  final RefreshCallback? onComboPackageRefresh;

  const ComboPackagePageView({
    super.key,
    required this.bloc,
    this.onComboClicked,
    this.onComboPackageRefresh,
  });

  @override
  State<ComboPackagePageView> createState() => _ComboPackagePageViewState();
}

class _ComboPackagePageViewState extends State<ComboPackagePageView> {
  // Scroll controller to detect end of the list
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final ScrollPosition position = _scrollController.position;
      if (position.pixels >= position.maxScrollExtent - Constants.kThreshold) {
        widget.bloc.add(LoadMoreComboPackageList());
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
          return LoadingSkeleton(
            height: UISizes.height.h96,
            width: double.infinity,
            borderRadius: UISizes.square.r16,
          );
        },
        itemCount: 10,
      );
    }

    return BlocSelector<ServiceListBloc, ServiceListState,
        List<ComboListEntity>>(
      selector: (state) => state.combos,
      builder: (context, combos) {
        if (combos.isEmpty) {
          return ComboPackageEmptyList(
            onRefresh: widget.onComboPackageRefresh,
          );
        }
        return _buildComboPackagePage(
          onClicked: widget.onComboClicked,
          entities: combos,
        );
      },
    );
  }

  Widget _buildComboPackagePage({
    required OnComboItemClick? onClicked,
    required List<ComboListEntity> entities,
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
            selector: (state) => state.hasComboReachedEnd,
            builder: (_, hasReachedEnd) {
              if (!hasReachedEnd) {
                return LoadingSkeleton(
                  height: UISizes.height.h96,
                  width: double.infinity,
                  borderRadius: UISizes.square.r16,
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          );
        }
        return UIPackageItem(
          entity: entities.elementAt(idx),
          onClicked: onClicked,
        );
      },
      itemCount: entities.length + 1,
    );
  }
}
