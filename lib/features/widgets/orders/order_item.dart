import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin OrderItemInterface {
  void onTakeReview();
  Future<void> onReOrder();
  Future<void> onCancelOrder();
}

class OrderItem extends StatelessWidget with OrderItemInterface {
  const OrderItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(UISizes.square.r12),
            decoration: BoxDecoration(color: UIColors.primaryColor),
            child: Row(
              children: [
                UIText(
                  title: "Gói Affordable",
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp16,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: onTakeReview,
                  child: Row(
                    children: [
                      UIText(
                        title: context.takeReview,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                        titleSize: UISizes.font.sp14,
                      ),
                      SizedBox(width: UISizes.square.r8),
                      SvgPicture.asset(UISvgs.editSvg),
                    ],
                  ),
                )
              ],
            ),
          ),
          ListView.separated(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (_, __) {
              return const UIPackageItem();
            },
            separatorBuilder: (_, __) {
              return Divider(
                color: UIColors.enableBorder,
                height: UISizes.height.h1,
              );
            },
            itemCount: 3,
          ),
          Divider(
            color: UIColors.enableBorder,
            height: UISizes.height.h1,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.square.r10,
              vertical: UISizes.square.r12,
            ),
            child: Row(
              children: [
                UIText(
                  title: context.status,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(width: UISizes.square.r4),
                _buildOrderStatus(context),
                const Spacer(),
                _buildActionButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderStatus(BuildContext context) {
    return _buildReceivedOrderStatus(context);
  }

  Widget _buildCompletedOrderStatus(BuildContext context) {
    return UIText(
      title: context.completed,
      titleColor: UIColors.green500,
      fontWeight: FontWeight.w600,
      titleSize: UISizes.font.sp12,
    );
  }

  Widget _buildReceivedOrderStatus(BuildContext context) {
    return UIText(
      title: context.received,
      titleColor: UIColors.yellow500,
      fontWeight: FontWeight.w600,
      titleSize: UISizes.font.sp12,
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return _buildCancelActionButton(context);
  }

  Widget _buildCancelActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: onCancelOrder,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.width.w16,
          vertical: UISizes.height.h8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r8),
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
        side: BorderSide(
          width: 1.0,
          color: UIColors.red500,
        ),
        fixedSize: Size(double.infinity, UISizes.height.h32),
      ),
      child: UIText(
        title: context.cancelOrder,
        titleColor: UIColors.red500,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildReOrderActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: onReOrder,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.width.w16,
          vertical: UISizes.height.h8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r8),
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
        side: BorderSide(
          width: 1.0,
          color: UIColors.primaryColor,
        ),
        fixedSize: Size(double.infinity, UISizes.height.h32),
      ),
      child: UIText(
        title: context.reOrder,
        titleColor: UIColors.primaryColor,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  void onTakeReview() {}

  @override
  Future<void> onCancelOrder() {
    return Future.value();
  }

  @override
  Future<void> onReOrder() {
    return Future.value();
  }
}

class UIPackageItem extends StatelessWidget {
  const UIPackageItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r12),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UISizes.square.r8),
            ),
            clipBehavior: Clip.hardEdge,
            child: CachedNetworkImage(
              imageUrl:
                  "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
              height: UISizes.square.r100,
              width: UISizes.square.r100,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UIText(
                    title: "Gói Massage tháng 90Gói Massage tháng 90",
                    maxLines: 2,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.text,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          UIText(
                            title: "60p",
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(width: UISizes.square.r8),
                          UIText(
                            title: "x1",
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(width: UISizes.square.r8),
                          UIText(
                            title: context.vnd("300.000"),
                            titleColor: UIColors.primaryColor,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      SizedBox(height: UISizes.square.r8),
                      UIText(
                        title: "08h30 - 09h30 25/07/2024",
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: UISizes.square.r8),
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                UISizes.square.r2,
                              ),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: CachedNetworkImage(
                              imageUrl:
                                  "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
                              height: UISizes.square.r16,
                              width: UISizes.square.r16,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: UISizes.width.w8),
                          UIText(
                            title: "Trần Thị Diễm Quỳnh",
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
