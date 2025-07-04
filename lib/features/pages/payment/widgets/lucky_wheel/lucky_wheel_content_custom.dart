import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class LuckyWheelBuilder {
  static List<PrizeEntity> buildSectors(List<PrizeEntity> prizes) {
    final List<PrizeEntity> result = [];
    final fillerPrize = PrizeEntity(
      name: 'Chúc bạn may mắn',
      image: UIImages.gift,
      quantity: 1,
      codeSetting: 0,
    );

    final fixedPrizes = prizes.length >= 6 ? prizes.sublist(0, 6) : prizes;
    final mysteryPrizes =
        prizes.length >= 12 ? prizes.sublist(6, 12) : prizes.sublist(6);

    final fixedList = List<PrizeEntity>.from(fixedPrizes);
    while (fixedList.length < 6) {
      fixedList.add(fillerPrize);
    }
    final mysteryList = List<PrizeEntity>.from(mysteryPrizes);
    while (mysteryList.length < 6) {
      mysteryList.add(fillerPrize);
    }

    for (int i = 0; i < 6; i++) {
      result.add(fixedList[i]);
      result.add(mysteryList[i]);
    }

    return result;
  }
}

class LuckyWheelController {
  final List<PrizeEntity> sectors;
  int spinsLeft;
  final StreamController<int> selectedController =
      StreamController<int>.broadcast();
  int? selectedIndex;
  final math.Random random = math.Random();

  LuckyWheelController({required this.sectors, required this.spinsLeft});

  void spin() {
    if (spinsLeft <= 0) return;
    final idx = random.nextInt(sectors.length);
    selectedIndex = idx;
    spinsLeft--;
    selectedController.add(idx);
  }

  void dispose() {
    selectedController.close();
  }
}

class LuckyWheelContentCustom extends StatefulWidget {
  final int spinsLeft;
  final bool isSpinning;
  final VoidCallback onSpin;
  final PrizeEntity? currentPrize;
  final String? spinError;

  const LuckyWheelContentCustom({
    super.key,
    required this.spinsLeft,
    required this.isSpinning,
    required this.onSpin,
    this.currentPrize,
    this.spinError,
  });

  @override
  State<LuckyWheelContentCustom> createState() =>
      _LuckyWheelContentCustomState();
}

class _LuckyWheelContentCustomState extends State<LuckyWheelContentCustom> {
  late StreamController<int> selectedController;
  int? selectedIndex;
  final math.Random random = math.Random();
  bool _hasSpun = false;

  @override
  void initState() {
    super.initState();
    selectedController = StreamController<int>.broadcast();
  }

  @override
  void didUpdateWidget(covariant LuckyWheelContentCustom oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSpinning && !_hasSpun) {
      _hasSpun = true;
      final idx = random.nextInt(12);
      selectedIndex = idx;
      selectedController.add(idx);
    }
    if (!widget.isSpinning && _hasSpun) {
      _hasSpun = false;
    }
  }

  @override
  void dispose() {
    selectedController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(UISizes.width.w16),
          child: UIText(
            title: 'VÒNG QUAY MAY MẮN',
            titleSize: UISizes.font.sp20,
            fontWeight: FontWeight.bold,
            titleColor: UIColors.white,
          ),
        ),
        UIText(
          title: 'Số lượt quay: ${widget.spinsLeft}',
          titleSize: UISizes.font.sp12,
          titleColor: UIColors.white,
        ),
        SizedBox(height: UISizes.height.h19),
        Flexible(
          child: SizedBox(
            width: UISizes.width.w300,
            height: UISizes.height.h350,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.only(top: UISizes.height.h25),
                    child: SizedBox(
                      width: UISizes.width.w250,
                      height: UISizes.height.h250,
                      child: FortuneWheel(
                        physics: CircularPanPhysics(
                          duration: Duration(seconds: 2),
                          curve: Curves.easeOut,
                        ),
                        selected: selectedController.stream,
                        animateFirst: false,
                        indicators: <FortuneIndicator>[
                          FortuneIndicator(
                            alignment: Alignment.topCenter,
                            child: Icon(
                              Icons.arrow_drop_down,
                              size: UISizes.square.r32,
                              color: UIColors.yellow500,
                            ),
                          ),
                        ],
                        items: List.generate(12, (i) {
                          return FortuneItem(
                            child: Transform.translate(
                              offset: const Offset(25, 0),
                              child: Align(
                                alignment: Alignment.center,
                                child: Image.asset(
                                  UIImages.gift,
                                  width: UISizes.width.w40,
                                  height: UISizes.height.h40,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            style: FortuneItemStyle(
                              color: i % 2 == 0
                                  ? UIColors.blue500
                                  : UIColors.white,
                              borderColor: UIColors.white,
                              borderWidth: 2,
                            ),
                          );
                        }),
                        onAnimationEnd: () {},
                      ),
                    ),
                  ),
                ),
                Image.asset(
                  UIImages.belt,
                  width: UISizes.width.w300,
                  height: UISizes.height.h350,
                  fit: BoxFit.contain,
                ),
                if (widget.spinError != null)
                  Positioned(
                    bottom: UISizes.height.h120,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        widget.spinError!,
                        style: TextStyle(
                          color: Colors.red.shade300,
                          fontSize: UISizes.font.sp12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.only(bottom: UISizes.height.h154),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: UIColors.primaryColor,
                      disabledBackgroundColor: UIColors.primaryColor,
                      shape: const CircleBorder(),
                      padding: EdgeInsets.all(UISizes.square.r24),
                      minimumSize: Size(UISizes.width.w80, UISizes.height.h80),
                    ),
                    onPressed: (widget.spinsLeft > 0 && !widget.isSpinning)
                        ? widget.onSpin
                        : null,
                    child: UIText(
                      title: 'QUAY',
                      titleColor: UIColors.white,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
