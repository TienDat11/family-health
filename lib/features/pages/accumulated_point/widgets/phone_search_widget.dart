import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';

class PhoneSearchWidget extends StatelessWidget {
  const PhoneSearchWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      child: UIOutlineSearchBox(
        onSearch: (onSearchTerm) {},
      ),
    );
  }
}
