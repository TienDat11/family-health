import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/pages/favorite/bloc/favorite_bloc.dart';
import 'package:glasses/features/pages/favorite/widgets/favorite_single_package_page_view.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  late final FavoriteBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = FavoriteBloc(
      fetchFavouriteUserUseCase: featureLocator(),
      storageRepository: featureLocator(),
    );
    _bloc.add(FetchFavoriteEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      header: BackTitleHeader(
        title: context.saved,
      ),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        bloc: _bloc,
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: UISizes.width.w16,
                  vertical: UISizes.height.h16,
                ),
                child: UIText(
                  title: context.savedService,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              Expanded(
                child: FavoriteSinglePackagePageView(
                  favorites: state.favorites,
                  isLoading: state.isInitialLoading,
                  onPackageClicked: (id) {},
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
