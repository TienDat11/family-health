import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/usecases/faq_usecases.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/help_center/bloc/help_center_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/domain/entities/faq_category_entity.dart';

@RoutePage()
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  late final HelpCenterBloc _helpCenterBloc;
  Set<int> _expandedIndexes = {};

  @override
  void initState() {
    super.initState();
    _helpCenterBloc = featureLocator<HelpCenterBloc>();
    _helpCenterBloc.add(FetchFaqsEvent());
  }

  @override
  void dispose() {
    _helpCenterBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.helpCenterTitle),
      body: Container(
        color: UIColors.white,
        child: Column(
          children: [
            FilterSearchWidget(onFilterPressed: () {}),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildIntroductionSection(context),
                      const SizedBox(height: 12),
                      _HelpCenterCards(),
                      const SizedBox(height: 12),
                      _buildFaqSection(context),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroductionSection(BuildContext context) {
    return UIText(
      title: context.introductionInformation,
      titleColor: UIColors.primaryColor,
      fontWeight: FontWeight.w600,
      titleSize: UISizes.font.sp14,
    );
  }

  Widget _buildFaqSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            UIText(
              title: context.frequentlyAskedQuestions,
              titleColor: UIColors.primaryColor,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
            ),
            Row(
              children: [
                UIText(title: context.category),
                SvgPicture.asset(UISvgs.arrowRightSvg),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        BlocBuilder<HelpCenterBloc, HelpCenterState>(
          bloc: _helpCenterBloc,
          builder: (context, state) {
            if (state.faqCategory.isNotEmpty &&
                state.selectedCategoryId == null) {
              Future.microtask(() {
                _helpCenterBloc.add(ChangeFaqCategoryEvent(
                  categoryId: state.faqCategory.first.id,
                ));
              });
            }
            if (state.faqCategory.isNotEmpty) {
              return _FaqCategoryTabBar(
                categories: state.faqCategory,
                selectedCategoryId: state.selectedCategoryId,
                onCategorySelected: (id) {
                  _helpCenterBloc.add(ChangeFaqCategoryEvent(categoryId: id));
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
        const SizedBox(height: 12),
        BlocBuilder<HelpCenterBloc, HelpCenterState>(
          bloc: _helpCenterBloc,
          builder: (context, state) {
            if (state.isInitialLoading || state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.errorMessage != null) {
              return Center(
                child: UIText(
                  title: 'Error: ${state.errorMessage}',
                  titleColor: UIColors.red500,
                  titleSize: UISizes.font.sp14,
                ),
              );
            } else if (state.faqs.isEmpty) {
              return Center(
                child: UIText(
                  title: 'No FAQs available',
                  titleColor: UIColors.gray500,
                  titleSize: UISizes.font.sp14,
                ),
              );
            } else {
              return _buildFaqList(state.faqs);
            }
          },
        ),
      ],
    );
  }

  Widget _buildFaqList(List<FaqModel> faqs) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        border: Border.all(color: UIColors.primaryColor.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: faqs.asMap().entries.map((entry) {
          final index = entry.key;
          final faq = entry.value;
          final isExpanded = _expandedIndexes.contains(index);
          return Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: Container(
              decoration: BoxDecoration(
                color: isExpanded ? UIColors.lightBlue50 : UIColors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ExpansionTile(
                backgroundColor: Colors.transparent,
                collapsedBackgroundColor: Colors.transparent,
                onExpansionChanged: (expanded) {
                  setState(() {
                    if (expanded) {
                      _expandedIndexes.add(index);
                    } else {
                      _expandedIndexes.remove(index);
                    }
                  });
                },
                initiallyExpanded: isExpanded,
                title: UIText(
                  title: faq.question,
                  titleColor:
                      isExpanded ? UIColors.primaryColor : UIColors.text,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: UIText(
                      title: faq.answer,
                      titleColor: UIColors.primaryColor,
                      titleSize: UISizes.font.sp14,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _HelpCenterCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 24) / 3;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _HelpCenterCard(
              icon: UISvgs.feedBack,
              label: context.complain,
              width: cardWidth,
              onTap: () => context.router.push(const HelpCenterComplainRoute()),
            ),
            _HelpCenterCard(
              icon: UISvgs.sync,
              label: context.depositWithdrawAction,
              width: cardWidth,
              onTap: () =>
                  context.router.push(const HelpCenterTransactionRoute()),
            ),
            _HelpCenterCard(
              icon: UISvgs.handMoneySvg,
              label: context.commissionAction,
              width: cardWidth,
              onTap: () => context.router.push(const HelpCenterWalletRoute()),
            ),
          ],
        );
      },
    );
  }
}

class _HelpCenterCard extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  final double width;

  const _HelpCenterCard({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 95,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          border: Border.all(color: UIColors.enableBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(icon),
            const SizedBox(height: 8),
            UIText(
              title: label,
              titleSize: UISizes.font.sp12,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _FaqCategoryTabBar extends StatelessWidget {
  final List<FaqCategoryEntity> categories;
  final String? selectedCategoryId;
  final Function(String) onCategorySelected;

  const _FaqCategoryTabBar({
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategoryId == category.id;
          return GestureDetector(
            onTap: () => onCategorySelected(category.id),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? UIColors.lightBlue50 : UIColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected
                      ? UIColors.primaryColor
                      : UIColors.enableBorder,
                  width: 1,
                ),
              ),
              child: UIText(
                title: category.name,
                titleColor: isSelected ? UIColors.primaryColor : UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ),
          );
        },
      ),
    );
  }
}
