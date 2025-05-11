import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class TechnicianAddCartScreen extends StatefulWidget {
  const TechnicianAddCartScreen({super.key});

  @override
  State<TechnicianAddCartScreen> createState() =>
      _TechnicianAddCartScreenState();
}

class _TechnicianAddCartScreenState extends State<TechnicianAddCartScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(
        title: context.addBank,
      ),
      body: Container(),
    );
  }
}
