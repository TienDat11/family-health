import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/services/ui_service_half_item.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';

@RoutePage()
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      header: const BackTitleHeader(
        title: "Đã lưu",
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.width.w16,
          vertical: UISizes.height.h16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: "Dịch vụ đã lưu",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
            ),
            SizedBox(height: UISizes.height.h12),
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (context, index) {
                return SizedBox(height: UISizes.height.h12);
              },
              itemBuilder: (context, index) {
                return SizedBox(height: UISizes.height.h12);
                // if (index % 3 == 1) {
                //   return UIServiceItem.full(
                //     onDeleteFavorite: _onDeleteFavoriteRequest,
                //   );
                // }
                // return Row(children: [
                //   Flexible(
                //     child: UIServiceItem.half(
                //       onDeleteFavorite: _onDeleteFavoriteRequest,
                //     ),
                //   ),
                //   SizedBox(width: UISizes.width.w12),
                //   Flexible(
                //     child: UIServiceItem.half(
                //       onDeleteFavorite: _onDeleteFavoriteRequest,
                //     ),
                //   ),
                // ]);
              },
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: "Nhân viên đã lưu",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
            ),
            SizedBox(height: UISizes.height.h12),
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (context, index) {
                return SizedBox(height: UISizes.height.h12);
              },
              itemBuilder: (context, index) {
                // if (index % 3 == 1) {
                //   return UITechnicianHalfItem(
                //     onDeleteFavorite: _onTechnicianDeleteFavoriteRequest,
                //   );
                // }
                // return Row(children: [
                //   Flexible(
                //     child: UITechnicianHalfItem(
                //       onDeleteFavorite: _onTechnicianDeleteFavoriteRequest,
                //     ),
                //   ),
                //   SizedBox(width: UISizes.width.w12),
                //   Flexible(
                //     child: UITechnicianHalfItem(
                //       onDeleteFavorite: _onTechnicianDeleteFavoriteRequest,
                //     ),
                //   ),
                // ]);
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _onDeleteFavoriteRequest() {
    ServiceCancelFavoriteDialog()
      ..initialize(context: context)
      ..show();
  }

  void _onTechnicianDeleteFavoriteRequest() {
    TechnicianCancelFavoriteDialog()
      ..initialize(context: context)
      ..show();
  }
}
