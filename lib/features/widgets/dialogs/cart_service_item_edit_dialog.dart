part of 'dialogs.dart';

class CartServiceItemEditDialog extends BaseDialog {
  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BorderImage.network(
              url:
                  "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
              heightImage: UISizes.square.r24,
              widthImage: UISizes.square.r24,
              borderRadius: UISizes.square.r2,
            ),
            SizedBox(width: UISizes.square.r12),
            UIText(
              title: "Massage dầu",
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.primaryColor,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          SizedBox(height: UISizes.height.h16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
            child: const UsingServiceTimesWidget(),
          ),
          SizedBox(height: UISizes.height.h16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
            child: const UIServiceUpdateTimeWidget(),
          ),
          SizedBox(height: UISizes.height.h16),
          const UIServiceUpdateTechnicianWidget(),
          SizedBox(height: UISizes.height.h28),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
            child: UIFullFillButton(
              onPressed: () {
                context.router.popForced();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.confirm,
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class UIServiceUpdateTechnicianWidget extends StatelessWidget {
  const UIServiceUpdateTechnicianWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  UIText(
                    title: context.technician,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                  const Spacer(),
                  UIText(
                    title: "${context.selected}:",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w300,
                    titleColor: UIColors.title,
                  ),
                  SizedBox(width: UISizes.width.w12),
                  UIText(
                    title: "1/3",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              UIText(
                title: "35  Thái Phiên, Phước Ninh, Hải Châu, Đà Nẵng",
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
                fontStyle: FontStyle.italic,
              ),
              SizedBox(height: UISizes.height.h12),
            ],
          ),
        ),
        Column(
          children: [
            SizedBox(
              height: UISizes.height.h396,
              child: PageView.builder(
                itemBuilder: (BuildContext context, int index) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(width: UISizes.square.r16),
                          Flexible(
                            child: UITechnicianHalfItem(
                              onDetailPressed: () {},
                              border: Border.all(color: UIColors.packageDot),
                            ),
                          ),
                          SizedBox(width: UISizes.width.w12),
                          Flexible(
                            child: UITechnicianHalfItem(
                              onDetailPressed: () {},
                              border: Border.all(color: UIColors.packageDot),
                              selectedBorder:
                                  Border.all(color: UIColors.focusBorder),
                              isSelected: true,
                            ),
                          ),
                          SizedBox(width: UISizes.square.r16),
                        ],
                      ),
                      SizedBox(height: UISizes.height.h12),
                      Row(
                        children: [
                          SizedBox(width: UISizes.square.r16),
                          Flexible(
                            child: UITechnicianHalfItem(
                              onDetailPressed: () {},
                              border: Border.all(color: UIColors.packageDot),
                            ),
                          ),
                          SizedBox(width: UISizes.width.w12),
                          Flexible(
                            child: UITechnicianHalfItem(
                              onDetailPressed: () {},
                              border: Border.all(color: UIColors.packageDot),
                              selectedBorder:
                                  Border.all(color: UIColors.focusBorder),
                              isSelected: true,
                            ),
                          ),
                          SizedBox(width: UISizes.square.r16),
                        ],
                      )
                    ],
                  );
                },
                itemCount: double.maxFinite.toInt(),
              ),
            ),
            SizedBox(height: UISizes.height.h12),
            DotsIndicator(
              dotsCount: 4,
              position: 1,
              decorator: DotsDecorator(
                spacing: EdgeInsets.symmetric(
                  horizontal: UISizes.square.r4,
                  vertical: UISizes.height.h8,
                ),
                size: Size.square(UISizes.square.r6),
                activeSize: Size(UISizes.square.r16, UISizes.square.r6),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UISizes.square.r6),
                ),
                activeColor: UIColors.primaryColor,
                color: UIColors.lightPrimaryColor,
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: UIText(
            title: context.additionalChargeFree("7km", "100.000 đ/km"),
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.red500,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class UIServiceUpdateTimeWidget extends StatelessWidget {
  const UIServiceUpdateTimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: UIText(
                title: context.selectCalendar,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.text,
              ),
            ),
            const UICalendarField(),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        TableCalendar(
          firstDay: DateTime.utc(2010, 10, 16),
          lastDay: DateTime.utc(2030, 3, 14),
          focusedDay: DateTime.now(),
          headerVisible: false,
          daysOfWeekVisible: false,
          calendarFormat: CalendarFormat.week,
          rowHeight: UISizes.height.h46,
          calendarStyle: const CalendarStyle(
            isTodayHighlighted: false,
          ),
          calendarBuilders: CalendarBuilders(
            prioritizedBuilder: (context, day, focusedDay) {
              return Container(
                decoration: BoxDecoration(
                  color: UIColors.lightBlue100,
                  borderRadius: BorderRadius.circular(UISizes.square.r5),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: UISizes.square.r4,
                ),
                constraints: BoxConstraints(
                  minWidth: UISizes.width.w46,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UIText(
                      title: day.day.toString(),
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                    ),
                    UIText(
                      title: DatetimeUtils.toDateOfWeek(context, day),
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: UISizes.height.h12),
        UIText(
          title: context.serveTime,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w400,
          titleColor: UIColors.text,
        ),
        SizedBox(height: UISizes.height.h8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const UIHourField(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r16,
              ),
              child: UIText(
                title: ":",
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.text,
              ),
            ),
            const UIMinuteField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(
          color: UIColors.enableBorder,
          height: UISizes.height.h1,
        ),
      ],
    );
  }
}

class UsingServiceTimesWidget extends StatelessWidget {
  const UsingServiceTimesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: UISizes.square.r12,
      children: [
        UIText(
          title: context.serviceUsedTime,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        UsedTimeServiceItem(
          duration: context.numOfMinutes(60),
          salePrice: "300.000",
          price: "450.000",
        ),
        UsedTimeServiceItem(
          duration: context.numOfMinutes(90),
          salePrice: "400.000",
          price: "600.000",
        ),
        UsedTimeServiceItem(
          duration: context.numOfMinutes(120),
          salePrice: "500.000",
          price: "750.000",
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(
          color: UIColors.enableBorder,
          height: UISizes.height.h1,
        ),
      ],
    );
  }
}

class UsedTimeServiceItem extends StatelessWidget {
  final String duration;
  final String salePrice;
  final String price;

  const UsedTimeServiceItem({
    super.key,
    required this.duration,
    required this.salePrice,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.lightBlue50,
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      padding: EdgeInsets.only(
        top: UISizes.square.r8,
        bottom: UISizes.square.r8,
        left: UISizes.square.r16,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: duration,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h4),
              Row(
                children: [
                  UIText(
                    title: context.vnd(salePrice),
                    titleSize: UISizes.font.sp18,
                    fontWeight: FontWeight.w700,
                    titleColor: UIColors.primaryColor,
                  ),
                  SizedBox(width: UISizes.square.r8),
                  UIText(
                    title: context.vnd(price),
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w300,
                    titleColor: UIColors.title,
                    fontStyle: FontStyle.italic,
                    decoration: TextDecoration.lineThrough,
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Row(children: [
            UIIconButton(
              background: Colors.transparent,
              child: SvgPicture.asset(UISvgs.fullMinusSvg),
            ),
            Container(
              width: UISizes.width.w20,
              alignment: Alignment.center,
              child: UIText(
                title: "4",
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
            ),
            UIIconButton(
              background: Colors.transparent,
              child: SvgPicture.asset(UISvgs.fullPlusSvg),
            ),
          ]),
        ],
      ),
    );
  }
}
