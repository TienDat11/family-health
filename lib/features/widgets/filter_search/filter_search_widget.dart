import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';

class FilterSearchWidget extends StatelessWidget {
  final VoidCallback? onFilterPressed;
  final ValueChanged<String>? onSearchPressed;

  const FilterSearchWidget({
    super.key,
    this.onFilterPressed,
    this.onSearchPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      color: UIColors.white,
      child: Row(
        children: [
          Expanded(
            child: UIOutlineSearchBox(
              onSearch: (value) {
                onSearchPressed?.call(value);
              }
            ),
          ),
          SizedBox(width: UISizes.width.w12),
          UIIconButton(
            onPressed: onFilterPressed,
            child: SvgPicture.asset(UISvgs.filterSvg),
          ),
        ],
      ),
    );
  }

  Future<String?> _showSearchDialog(BuildContext context) async {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(context.search),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: context.search,
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: const Text("Search"),
            ),
          ],
        );
      },
    );
  }
}
