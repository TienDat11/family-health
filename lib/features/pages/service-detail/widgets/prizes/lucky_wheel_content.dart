import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/features/pages/service-detail/widgets/prizes/prize_dialog.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'dart:math';
import 'package:glasses/features/widgets/labels/ui_text.dart';


class LuckyWheelContent extends StatefulWidget {
  const LuckyWheelContent({super.key});

  @override
  _LuckyWheelContentState createState() => _LuckyWheelContentState();
}

class _LuckyWheelContentState extends State<LuckyWheelContent> {
  int spinsLeft = 1;
  final selectedController = StreamController<int>.broadcast();
  List<PrizeEntity> prizes = [
    PrizeEntity(name: 'Tủ lạnh', image: UIImages.creditCard),
    PrizeEntity(name: 'Xe máy', image: UIImages.creditCard),
    PrizeEntity(name: 'Tivi', image: UIImages.creditCard),
    PrizeEntity(name: 'Máy giặt', image: UIImages.creditCard),
    PrizeEntity(name: 'Xe hơi', image: UIImages.creditCard),
    PrizeEntity(name: 'Hộp quà 1', image: UIImages.creditCard),
  ];

  @override
  void initState() {
    super.initState();
    selectedController.stream.listen((index) {
      if (index >= 0 && index < prizes.length) {
        var prize = prizes[index];
        showDialog(
          context: context,
          builder: (context) => PrizeDialog(prize: prize),
        );
      }
    });
  }

  @override
  void dispose() {
    selectedController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [UIColors.blue500, UIColors.blue300],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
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
          GestureDetector(
            onTap: () {
              if (spinsLeft > 0) {
                final random = Random();
                final index = random.nextInt(prizes.length);
                selectedController.add(index);
                setState(() {
                  spinsLeft--;
                });
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bạn đã hết lượt quay')),
                );
              }
            },
            child: SizedBox(
              height: 300,
              width: 300,
              child: FortuneWheel(
                selected: selectedController.stream,
                items: [
                  for (var i = 0; i < prizes.length; i++)
                    FortuneItem(
                      child: Image.asset(prizes[i].image, fit: BoxFit.contain),
                      style: FortuneItemStyle(
                        color: i % 2 == 0 ? UIColors.white : UIColors.blue500,
                      ),
                    ),
                ],
                indicators: [
                  FortuneIndicator(
                    alignment: Alignment.bottomCenter,
                    child: TriangleIndicator(
                      color: UIColors.yellow500,
                      width: 20.0,
                      height: 20.0,
                      elevation: 0,
                    ),
                  ),
                ],
                styleStrategy: const AlternatingStyleStrategy(),
              ),
            ),
          ),
          // Padding(
          //   padding: EdgeInsets.all(16),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       Image.asset('assets/svgs/star.svg', width: 50),
          //       const SizedBox(width: 10),
          //       Image.asset('assets/svgs/star.svg', width: 50),
          //       const SizedBox(width: 10),
          //       Image.asset('assets/svgs/star.svg', width: 50),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}