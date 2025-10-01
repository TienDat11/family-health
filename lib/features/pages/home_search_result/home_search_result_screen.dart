import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/home/widgets/home_package_list.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/pages/home_search_result/bloc/home_search_result_bloc.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';

@RoutePage()
class HomeSearchResultScreen extends StatefulWidget {
  const HomeSearchResultScreen({super.key});

  @override
  State<HomeSearchResultScreen> createState() => _HomeSearchResultScreenState();
}

class _HomeSearchResultScreenState extends State<HomeSearchResultScreen> {
  late final HomeSearchResultBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = featureLocator<HomeSearchResultBloc>()..add(FetchCombosEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      header: BackTitleHeader(title: context.search),
      bloc: bloc,
      body: BlocBuilder<HomeSearchResultBloc, HomeSearchResultState>(
        bloc: bloc,
        builder: (context, state) {
          return FlexibleScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UISearchInput(
                  padding: EdgeInsets.only(
                    top: UISizes.height.h12,
                    left: UISizes.width.w16,
                    right: UISizes.width.w16,
                  ),
                  initialText: state.searchQuery,
                  onChanged: (text) => bloc.add(SearchCombosEvent(text)),
                  onSubmitted: (text) => bloc.add(SearchCombosEvent(text)),
                ),
                SizedBox(height: UISizes.height.h16),
                BlocSelector<HomeSearchResultBloc, HomeSearchResultState,
                    List<ComboListEntity>>(
                  selector: (state) => state.combos,
                  builder: (context, combos) {
                    return HomePackageList(
                      combos: combos,
                      onClicked: openComboDetail,
                      isInitialLoading: state.isInitialLoading,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void openComboDetail(ComboListEntity entity) {
    context.router.push(ComboDetailRoute(id: entity.id));
  }
}

class _ComboSearchDelegate extends SearchDelegate<String?> {
  _ComboSearchDelegate({String? initialQuery}) {
    query = initialQuery ?? '';
  }

  @override
  String? get searchFieldLabel => 'Tìm combo...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    close(context, query.trim());
    return const SizedBox.shrink();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const SizedBox.shrink();
  }
}
