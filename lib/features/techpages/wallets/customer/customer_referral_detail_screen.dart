import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/headers/back_title_with_actions_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class CustomerReferralDetailScreen extends StatefulWidget {
  final String id;
  const CustomerReferralDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<CustomerReferralDetailScreen> createState() =>
      _CustomerReferralDetailScreenState();
}

class _CustomerReferralDetailScreenState
    extends State<CustomerReferralDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: const BackTitleHeader(
        title: "Chi tiết giới thiệu KH",
      ),
      body: Container(
        decoration: BoxDecoration(
          color: UIColors.white,
        ),
        margin: EdgeInsets.symmetric(
          vertical: UISizes.height.h16,
        ),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: UIColors.primary, width: 2),
              ),
              padding: EdgeInsets.all(UISizes.square.r4),
              child: ClipOval(
                clipBehavior: Clip.hardEdge,
                child: CachedNetworkImage(
                  imageUrl:
                      "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
                  height: UISizes.square.r88,
                  width: UISizes.square.r88,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: "Nguyễn Thị Thu Hồng",
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: UISizes.height.h24),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Mã đơn hàng",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "#D455812",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Mã đơn hàng",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "#D455812",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Số điện thoại",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "0329166652",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Thời gian đặt dịch vụ",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "12:45, 16/08/2024",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Dịch vụ",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "Massage dầu 60p x1",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Tiền dịch vụ",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "300.000 đ",
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Tiền hoa hồng được nhận (75% LNR )",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "#D455812",
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Trạng thái thưởng hoa hồng",
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: "#D455812",
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: UISizes.height.h24),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16,
              ),
              child: UIText(
                title:
                    "Lưu ý: Hoa hồng sẽ không được áp dụng khi khách hàng do KTV giới thiệu có sử dụng voucher giảm giá hoặc free gói.",
                titleColor: UIColors.red500,
                titleSize: UISizes.font.sp12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerItem() {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r8),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.all(UISizes.square.r12),
      child: Row(
        children: [
          BorderImage.network(
            url: null,
            widthImage: UISizes.square.r60,
            heightImage: UISizes.square.r60,
            borderRadius: UISizes.square.r30,
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    UIText(
                      title: "Nguyễn Thị Thu Hồng",
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "(16/08/2024)",
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    UIText(
                      title: "Dịch vụ:",
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w300,
                      titleColor: UIColors.title,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "Massage dầu 30 phút",
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    UIText(
                      title: "Trạng thái:",
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w300,
                      titleColor: UIColors.title,
                      fontStyle: FontStyle.italic,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "Hoàn thành",
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.green500,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
