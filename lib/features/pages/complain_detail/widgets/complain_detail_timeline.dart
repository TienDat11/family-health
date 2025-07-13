import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/shared/ui_images.dart';

class ComplainDetailTimeline extends StatelessWidget {
  final ComplainDetailEntity complain;
  const ComplainDetailTimeline({super.key, required this.complain});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title:
              'Đơn hàng khiếu nại của bạn đã được xử lý. Nếu bạn có thắc mắc vui lòng liên hệ bộ phận CSKH của Family Health để được hỗ trợ.',
          titleSize: UISizes.font.sp13,
          titleColor: UIColors.gray600,
          fontWeight: FontWeight.w400,
        ),
        SizedBox(height: UISizes.height.h16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildStep(
              context,
              isDone: true,
              title: 'Đã khởi tạo yêu cầu',
              date: _formatDate(complain.dateRequest),
            ),
            _buildConnector(),
            _buildStep(
              context,
              isDone: complain.dateRefund != null,
              title: complain.dateRefund != null
                  ? 'Đã hoàn tiền'
                  : 'Chưa hoàn tiền',
              date: _formatDate(complain.dateRefund),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep(BuildContext context,
      {required bool isDone, required String title, String? date}) {
    return Row(
      children: [
        SvgPicture.asset(
          isDone ? UISvgs.doneSvg : UISvgs.wrongSvg,
          height: UISizes.height.h28,
          width: UISizes.width.w28,
        ),
        SizedBox(width: UISizes.width.w14),
        Column(
          children: [
            UIText(
              title: title,
              titleSize: UISizes.font.sp13,
              fontWeight: FontWeight.w500,
              titleColor: UIColors.text,
              textAlign: TextAlign.center,
            ),
            if (date != null)
              UIText(
                title: date,
                titleSize: UISizes.font.sp12,
                titleColor: UIColors.gray500,
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildConnector() {
    return Padding(
      padding: EdgeInsets.only(left: UISizes.height.h14),
      child: Container(
        height: UISizes.height.h30,
        width: 2,
        color: UIColors.primaryColor,
      ),
    );
  }

  String? _formatDate(DateTime? date) {
    if (date == null) return null;
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
