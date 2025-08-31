import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/faq_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/fortune-wheel/bloc/fortune_wheel_bloc.dart';
import 'package:glasses/features/pages/fortune-wheel/widgets/lucky_number_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class FortuneWheelScreen extends StatefulWidget {
  const FortuneWheelScreen({super.key});

  @override
  State<FortuneWheelScreen> createState() => _FortuneWheelScreenState();
}

class _FortuneWheelScreenState extends State<FortuneWheelScreen> {
  late FortuneWheelBloc _bloc;
  final Set<int> _expandedIndexes = {};
  @override
  void initState() {
    _bloc = featureLocator.get<FortuneWheelBloc>();
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialFortuneWheelEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Số may mắn",
      ),
      body: BlocBuilder<FortuneWheelBloc, FortuneWheelState>(
        builder: (_, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  color: UIColors.white,
                  child: ListView.separated(
                    padding: EdgeInsets.all(UISizes.square.r16),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (_, idx) {
                      return LuckyNumberWidget(
                        entity: state.entities.elementAt(idx),
                      );
                    },
                    separatorBuilder: (_, __) {
                      return SizedBox(height: UISizes.height.h16);
                    },
                    itemCount: state.entities.length,
                  ),
                ),
                SizedBox(height: UISizes.height.h16),
                Container(
                  color: UIColors.white,
                  child: _buildFaqList(state.faqs),
                ),
                SizedBox(height: UISizes.height.h16),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFaqList(List<FAQEntity> faqs) {
    return ListView.separated(
      padding: EdgeInsets.all(UISizes.square.r16),
      itemCount: faqs.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemBuilder: (context, index) {
        final faq = faqs[index];
        final isExpanded = _expandedIndexes.contains(index);

        return Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: Container(
            decoration: BoxDecoration(
              color: isExpanded ? UIColors.lightBlue50 : UIColors.white,
              border: Border.all(color: UIColors.primaryColor.withOpacity(0.2)),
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
                title: faq.question ?? '',
                titleColor: isExpanded ? UIColors.primaryColor : UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                  child: UIText(
                    title: faq.answer ?? '',
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
                SizedBox(height: UISizes.height.h16),
              ],
            ),
          ),
        );
      },
    );
  }
}
