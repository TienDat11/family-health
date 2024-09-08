import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';

class OrderSearchWidget extends StatelessWidget {
  const OrderSearchWidget({super.key});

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
                  onSearch: () {},
                ),
              ),
              SizedBox(width: UISizes.width.w12),
              const UIIconButton(),
            ],
          ),
        ],
      ),
    );
  }
}
