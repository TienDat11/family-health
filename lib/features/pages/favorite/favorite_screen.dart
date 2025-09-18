import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/favorite/bloc/favorite_bloc.dart';
import 'package:glasses/features/pages/favorite/widgets/favorite_service_siliver.dart';
import 'package:glasses/features/pages/favorite/widgets/favorite_combo_sliver.dart';
import 'package:glasses/features/pages/favorite/widgets/favorite_technician_list.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';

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
    _bloc = featureLocator<FavoriteBloc>()..add(FetchFavoriteEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      header: BackTitleHeader(title: context.saved),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        bloc: _bloc,
        buildWhen: (p, c) =>
            p.favorites != c.favorites ||
            p.favoriteTechnicians != c.favoriteTechnicians ||
            p.fetchFavouriteCombo != c.fetchFavouriteCombo ||
            p.isInitialLoading != c.isInitialLoading,
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              _sectionHeader(context.savedService),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                sliver: FavoriteServiceSliver(
                  favorites: state.favorites,
                  loading: state.isInitialLoading,
                  onPackageClicked: (id) {
                    context.router.push(ServiceDetailRoute(id: id));
                  },
                ),
              ),
              _sectionHeader('Combo đã lưu'),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                sliver: FavoriteComboSliver(
                  favoriteCombo: state.fetchFavouriteCombo,
                  loading: state.isInitialLoading,
                  onComboClicked: (id) {
                    context.router.push(ComboDetailRoute(id: id));
                  },
                ),
              ),
              _sectionHeader('Kỹ thuật viên đã lưu'),
              SliverToBoxAdapter(
                child: FavoriteTechnicianList(
                  entities: state.favoriteTechnicians
                      .map((e) => e.expertiseTechnicianId)
                      .whereType<ExpertiseTechnicianEntity>()
                      .toList(),
                  isInitialLoading: state.isInitialLoading,
                  onItemPressed: (expertiseTechnician) {
                    context.router.push(TechnicianDetailRoute(
                        expertiseId: expertiseTechnician.id));
                  },
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
            ],
          );
        },
      ),
    );
  }

  SliverToBoxAdapter _sectionHeader(String title) => SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            UISizes.width.w16,
            UISizes.height.h16,
            UISizes.width.w16,
            UISizes.height.h8,
          ),
          child: UIText(
            title: title,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
        ),
      );
}
