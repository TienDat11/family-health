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
import 'package:glasses/domain/entities/expertise_technician_entity.dart';

@RoutePage()
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});
  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  late final FavoriteBloc _bloc;
  static const _serviceBase = 2;
  static const _comboBase = 1;
  static const _techBase = 2;

  int _serviceVisible = _serviceBase;
  int _comboVisible = _comboBase;
  int _techVisible = _techBase;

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
          final serviceTotal =
              state.favorites.where((e) => e.service != null).length;
          final comboTotal = state.fetchFavouriteCombo
              .where((e) => e.monthComboId != null)
              .length;
          final techTotal = state.favoriteTechnicians
              .map((e) => e.expertiseTechnicianId)
              .whereType<ExpertiseTechnicianEntity>()
              .length;

          final serviceExpanded = _serviceVisible > _serviceBase;
          final comboExpanded = _comboVisible > _comboBase;
          final techExpanded = _techVisible > _techBase;

          return CustomScrollView(
            slivers: [
              _sectionHeader(context.savedService),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                sliver: FavoriteServiceSliver(
                  favorites: state.favorites,
                  loading: state.isInitialLoading,
                  visibleCount: _serviceVisible,
                  onPackageClicked: (id) {
                    context.router.push(ServiceDetailRoute(id: id));
                  },
                ),
              ),
              // Nút Xem thêm/Thu gọn dưới cùng section Dịch vụ
              _loadMoreButtonSliver(
                show: serviceTotal > _serviceBase || serviceExpanded,
                expanded: serviceExpanded,
                onTap: () => setState(() {
                  if (serviceExpanded && _serviceVisible >= serviceTotal) {
                    _serviceVisible = _serviceBase; // Thu gọn
                  } else if (_serviceVisible < serviceTotal) {
                    _serviceVisible =
                        (_serviceVisible + 2).clamp(0, serviceTotal);
                  } else {
                    _serviceVisible = _serviceBase;
                  }
                }),
              ),

              _sectionHeader('Combo đã lưu'),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                sliver: FavoriteComboSliver(
                  favoriteCombo: state.fetchFavouriteCombo,
                  loading: state.isInitialLoading,
                  visibleCount: _comboVisible,
                  onComboClicked: (id) {
                    context.router.push(ComboDetailRoute(id: id));
                  },
                ),
              ),
              _loadMoreButtonSliver(
                show: comboTotal > _comboBase || comboExpanded,
                expanded: comboExpanded,
                onTap: () => setState(() {
                  if (comboExpanded && _comboVisible >= comboTotal) {
                    _comboVisible = _comboBase; // Thu gọn
                  } else if (_comboVisible < comboTotal) {
                    _comboVisible = (_comboVisible + 1).clamp(0, comboTotal);
                  } else {
                    _comboVisible = _comboBase;
                  }
                }),
              ),

              _sectionHeader('Kỹ thuật viên đã lưu'),

              SliverToBoxAdapter(
                child: FavoriteTechnicianList(
                  entities: state.favoriteTechnicians
                      .map((e) => e.expertiseTechnicianId)
                      .whereType<ExpertiseTechnicianEntity>()
                      .toList(),
                  isInitialLoading: state.isInitialLoading,
                  visibleCount: _techVisible,
                  onLoadMore: () => setState(() {
                    if (_techVisible < techTotal) {
                      _techVisible = (_techVisible + 2).clamp(0, techTotal);
                    }
                  }),
                  onCollapse: () => setState(() => _techVisible = _techBase),
                  onItemPressed: (expertiseTechnician) {
                    context.router.push(
                      TechnicianDetailRoute(
                          expertiseId: expertiseTechnician.id),
                    );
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

  SliverToBoxAdapter _loadMoreButtonSliver({
    required bool show,
    required bool expanded,
    required VoidCallback onTap,
  }) {
    if (!show) return const SliverToBoxAdapter(child: SizedBox.shrink());
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(
          top: UISizes.height.h8,
          bottom: UISizes.height.h12, // tạo nhịp với section tiếp theo
        ),
        child: Center(
          child: GestureDetector(
            onTap: onTap,
            child: UIText(
              title: expanded ? 'Thu gọn' : 'Xem thêm',
              titleColor: UIColors.primary,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
            ),
          ),
        ),
      ),
    );
  }
}
