import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/features/pages/service-detail/widgets/prizes/prize_dialog.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';

class LuckyWheelContentCustom extends StatefulWidget {
  const LuckyWheelContentCustom({super.key});

  @override
  State<LuckyWheelContentCustom> createState() => _LuckyWheelContentCustomState();
}

class _LuckyWheelContentCustomState extends State<LuckyWheelContentCustom> with SingleTickerProviderStateMixin {
  int spinsLeft = 100;
  List<PrizeEntity> prizes = [
    PrizeEntity(name: 'Tủ lạnh', image: UIImages.fridge),
    PrizeEntity(name: 'Phần quà 1', image: UIImages.gift),
    PrizeEntity(name: 'Mũ bảo hiểm 3/4', image: UIImages.helmet),
    PrizeEntity(name: 'Phần qùa 2', image: UIImages.gift),
    PrizeEntity(name: 'Xe máy SH 250', image: UIImages.motoSh),
    PrizeEntity(name: 'Phần quà 3', image: UIImages.gift),
    PrizeEntity(name: 'Máy giặt thông minh', image: UIImages.washingMachine),
    PrizeEntity(name: 'Phần quà 4', image: UIImages.gift),
    PrizeEntity(name: 'Tivi', image: UIImages.tivi),
    PrizeEntity(name: 'Phần quà 5', image: UIImages.gift),
    PrizeEntity(name: 'Ô tô Mercerdes', image: UIImages.oto),
    PrizeEntity(name: 'Phần quà 6', image: UIImages.gift),
  ];
  int randomSectorIndex = -1;
  double angle = 0;
  bool spinning = false;
  PrizeEntity earnedValue = PrizeEntity(name: '', image: '');
  int spins = 0;
  math.Random random = math.Random();
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );
    animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.decelerate),
    );
    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          recordStats();
        });
        showPrizeDialog();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double availableWidth = constraints.maxWidth;
        double availableHeight = constraints.maxHeight;
        double maxBeltWidth = availableWidth * 0.9;
        double maxBeltHeight = availableHeight * 0.95;
        double scale = math.min(maxBeltWidth / Constants.originalBeltWidth,
            maxBeltHeight / Constants.originalBeltHeight);
        double beltWidth = Constants.originalBeltWidth * scale;
        double beltHeight = Constants.originalBeltHeight * scale;
        double wheelSize = Constants.originalCircularPartHeight * scale;
        double offsetY = Constants.offsetYOriginal * scale;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: UIText(
                title: 'VÒNG QUAY MAY MẮN',
                titleSize: 20,
                fontWeight: FontWeight.bold,
                titleColor: UIColors.white,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: UIText(
                title: 'Số lượt quay: $spinsLeft',
                titleSize: 16,
                titleColor: UIColors.white,
              ),
            ),
            Center(
              child: Container(
                width: beltWidth,
                height: beltHeight,
                child: Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Positioned(
                      top: offsetY + 23,
                      left: (beltWidth - wheelSize) / 2 + 25,
                      child: InkWell(
                        onTap: () {
                          if (!spinning && spinsLeft > 0) {
                            spin();
                          } else if (spinsLeft <= 0) {
                            showDialog(
                              context: context,
                              builder: (context) =>
                                  AlertDialog(
                                    title: UIText(
                                      title: 'Thông báo',
                                      titleSize: UISizes.font.sp20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    content: UIText(
                                      title: 'Không còn lượt quay',
                                      titleSize: UISizes.font.sp16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    actions: [
                                      UIFullFillButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: UIText(title: 'Đóng'),
                                      ),
                                    ],
                                  ),
                            );
                          }
                        },
                        child: AnimatedBuilder(
                          animation: animation,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: animation.value * angle,
                              child: Container(
                                width: wheelSize - 45,
                                height: wheelSize - 45,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(UIImages.wheel),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    IgnorePointer(
                      child: Container(
                        width: beltWidth,
                        height: beltHeight,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(UIImages.belt),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void spin() {
    if (spinning || spinsLeft <= 0) return;
    randomSectorIndex = random.nextInt(prizes.length);
    angle = generateRandomRadianToSpinTo();
    controller.reset();
    spinning = true;
    controller.forward();
  }

  double generateRandomRadianToSpinTo() {
    double sectorRadian = 2 * math.pi / prizes.length;
    int fullRotations = prizes.length;
    return fullRotations.toDouble() * 2 * math.pi -
        randomSectorIndex.toDouble() * sectorRadian;
  }

  void recordStats() {
    earnedValue = prizes[randomSectorIndex];
    spins += 1;
    spinsLeft -= 1;
    spinning = false;
  }

  void showPrizeDialog() {
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => PrizeDialog(prize: earnedValue),
      );
    }
  }
}
