import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/features/pages/commission-policy/bloc/commission_policy_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class CommisionPolicyScreen extends StatefulWidget {
  const CommisionPolicyScreen({super.key});

  @override
  State<CommisionPolicyScreen> createState() => _CommisionPolicyScreenState();
}

class _CommisionPolicyScreenState extends State<CommisionPolicyScreen> {
  late CommissionPolicyBloc _bloc;
  Set<int> _expandedIndexes = {};

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<CommissionPolicyBloc>();
    _bloc.add(LoadCommissionPolicyEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        backgroundColor: UIColors.white,
        body: SafeArea(
          child: Column(
            children: [
              const BackTitleHeader(title: 'Chính sách hoa hồng'),
              Expanded(
                child: BlocBuilder<CommissionPolicyBloc, CommissionPolicyState>(
                  builder: (context, state) {
                    if (state.errorMessage != null) {
                      return Center(
                        child: UIText(title: 'Lỗi: ${state.errorMessage}'),
                      );
                    }

                    if (state.faqList != null &&
                        state.faqList!.data.isNotEmpty) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: UISizes.width.w16,
                              vertical: UISizes.height.h16,
                            ),
                            child: UIRichText(
                              title:
                                  'Giới thiệu *Family Health* cho bạn bè và cùng nhau tận hưởng những giây phút thư giãn tại spa với giá ưu đãi. Bạn sẽ nhận được [Số tiền/Phần trăm]% giá trị đơn hàng đầu tiên của người được giới thiệu. Càng giới thiệu, càng tiết kiệm!',
                              titleColor: UIColors.text,
                              titleSize: UISizes.font.sp16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Expanded(
                            child: _buildFaqList(state.faqList!.data),
                          ),
                        ],
                      );
                    }

                    return const Center(
                      child: UIText(
                          title: 'Không có dữ liệu chính sách hoa hồng.'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFaqList(List<FaqModel> faqs) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: faqs.length,
      itemBuilder: (context, index) {
        final faq = faqs[index];
        final isExpanded = _expandedIndexes.contains(index);

        return Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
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
                  padding: const EdgeInsets.all(16),
                  child: UIText(
                    title: faq.answer ?? '',
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
