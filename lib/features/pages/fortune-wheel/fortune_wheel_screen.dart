import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/fortune-wheel/bloc/fortune_wheel_bloc.dart';
import 'package:glasses/features/pages/fortune-wheel/widgets/lucky_number_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class FortuneWheelScreen extends StatefulWidget {
  const FortuneWheelScreen({super.key});

  @override
  State<FortuneWheelScreen> createState() => _FortuneWheelScreenState();
}

class _FortuneWheelScreenState extends State<FortuneWheelScreen> {
  late FortuneWheelBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<FortuneWheelBloc>();
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialFortuneWheelEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Số may mắn",
      ),
      body: BlocBuilder<FortuneWheelBloc, FortuneWheelState>(
        builder: (_, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (_, idx) {
                    return LuckyNumberWidget(
                      entity: state.entities.elementAt(idx),
                    );
                  },
                  separatorBuilder: (_, __) {
                    return SizedBox(height: UISizes.height.h16);
                  },
                  itemCount: state.entities.length,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
