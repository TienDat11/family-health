import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UIOrderPackageItem extends StatelessWidget {
  const UIOrderPackageItem({super.key});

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
