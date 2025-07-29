import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';

class FilterSearchWidget extends StatelessWidget {
  final VoidCallback? onFilterPressed;
  final ValueChanged<String>? onSearchChanged;

  const FilterSearchWidget({
    super.key,
    this.onFilterPressed,
    this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      color: UIColors.white,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: UIOutlineSearchBox(
                  onSearch: onSearchChanged,
                ),
              ),
              SizedBox(width: UISizes.width.w12),
              UIIconButton(
                onPressed: onFilterPressed,
                child: SvgPicture.asset(UISvgs.filterSvg),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
