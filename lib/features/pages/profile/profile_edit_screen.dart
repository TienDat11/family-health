import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: const BackTitleHeader(title: "Thông tin liên hệ"),
      body: FlexibleScrollView(
        child: Padding(
          padding: EdgeInsets.all(UISizes.square.r16),
          child: Column(
            children: [
              Stack(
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
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: UISizes.square.r28,
                        width: UISizes.square.r28,
                        decoration: BoxDecoration(
                          color: UIColors.primary,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(UISizes.square.r4),
                        child: SvgPicture.asset(UISvgs.cameraSvg),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h24),
              Wrap(
                runSpacing: UISizes.height.h16,
                children: [
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.username,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      const UITextField(enabled: false),
                    ],
                  ),
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.fullName,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      UITextField(),
                    ],
                  ),
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.phoneNumber,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      UITextField(),
                    ],
                  ),
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.email,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      UITextField(),
                    ],
                  ),
                  Row(
                    children: [
                      Flexible(
                        flex: 2,
                        child: Wrap(
                          runSpacing: UISizes.height.h8,
                          children: [
                            UIText(
                              title: context.email,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            UISelectField(),
                          ],
                        ),
                      ),
                      SizedBox(width: UISizes.width.w16),
                      Flexible(
                        flex: 3,
                        child: Wrap(
                          runSpacing: UISizes.height.h8,
                          children: [
                            UIText(
                              title: context.email,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            UICalendarField(
                              selectedDate: DateTime.now(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: UISizes.square.r8),
                    child: UIFullFillButton(
                      onPressed: () {
                        ProfileEditSuccessDialog()
                          ..initialize(context: context)
                          ..show();
                      },
                      isFullWidth: true,
                      isEnabled: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(
                        title: context.save,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
