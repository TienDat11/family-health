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
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  late HelpCenterBloc _helpCenterBloc;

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
    return Scaffold(
      backgroundColor: UIColors.white,
      body: Column(
        children: [
          BackTitleHeader(title: context.helpCenterTitle),
          const SizedBox(height: 12),
          FilterSearchWidget(onFilterPressed: () {}),
          const SizedBox(height: 12),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.introductionInformation,
                      titleColor: UIColors.primaryColor,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _HelpCenterCard(
                          icon: UISvgs.feedBack,
                          label: context.complain,
                          onTap: () {
                            context.router
                                .push(const HelpCenterComplainRoute());
                          },
                        ),
                        const SizedBox(width: 12),
                        _HelpCenterCard(
                          icon: UISvgs.sync,
                          label: context.depositWithdrawAction,
                          onTap: () {
                            context.router
                                .push(const HelpCenterTransactionRoute());
                          },
                        ),
                        const SizedBox(width: 12),
                        _HelpCenterCard(
                          icon: UISvgs.handMoneySvg,
                          label: context.commissionAction,
                          onTap: () {
                            context.router.push(const HelpCenterWalletRoute());
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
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
                        if (state.isInitialLoading || state.isLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state.errorMessage != null) {
                          return Center(
                              child: Text('Error: ${state.errorMessage}'));
                        } else if (state.faqs.isEmpty) {
                          return const Center(child: Text('No FAQs available'));
                        } else {
                          return Container(
                            decoration: BoxDecoration(
                              color: UIColors.white,
                              border: Border.all(
                                  color:
                                      UIColors.primaryColor.withOpacity(0.2)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: state.faqs
                                  .map((faq) => ExpansionTile(
                                        title: UIText(
                                          title: faq.question,
                                          titleColor: UIColors.primaryColor,
                                          fontWeight: FontWeight.w600,
                                          titleSize: UISizes.font.sp14,
                                        ),
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: UIColors.lightBlue50,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: UIColors.black
                                                      .withOpacity(0.1),
                                                  blurRadius: 4,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: UIText(
                                              title: faq.answer,
                                            ),
                                          ),
                                        ],
                                      ))
                                  .toList(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpCenterCard extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _HelpCenterCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        height: 95,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          border: Border.all(color: UIColors.enableBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(icon),
            const SizedBox(height: 8),
            UIText(title: label),
          ],
        ),
      ),
    );
  }
}
