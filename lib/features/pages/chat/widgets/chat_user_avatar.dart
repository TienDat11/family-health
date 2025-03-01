import 'package:flutter/material.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ChatUserAvatar extends StatelessWidget {
  final String? avatarUrl;
  final String fullName;

  const ChatUserAvatar({
    super.key,
    this.avatarUrl,
    required this.fullName,
  });

  @override
  Widget build(BuildContext context) {
    if (avatarUrl != null) {
      return BorderImage.network(
        url: "${RemoteConfig().kBaseURL}/$avatarUrl",
        borderRadius: UISizes.width.w24,
        widthImage: UISizes.width.w48,
        heightImage: UISizes.width.w48,
      );
    }

    return CircleAvatar(
      radius: UISizes.width.w24,
      backgroundColor: UIColors.white,
      child: UIText(
        title: fullName[0].toUpperCase(),
        titleColor: UIColors.black,
        fontWeight: FontWeight.bold,
        titleSize: UISizes.font.sp18,
      ),
    );
  }
}
