import 'package:auto_route/annotations.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile-payment/bloc/add_bank_payment_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class AddBankPaymentScreen extends StatefulWidget {
  const AddBankPaymentScreen({super.key});

  @override
  State<AddBankPaymentScreen> createState() => _AddBankPaymentScreenState();
}

class _AddBankPaymentScreenState extends State<AddBankPaymentScreen> {
  late AddBankPaymentBloc _bloc;
  late TextEditingController _nameController;
  late TextEditingController _accountController;

  @override
  void initState() {
    _bloc = featureLocator.get<AddBankPaymentBloc>();
    super.initState();
    _nameController = TextEditingController();
    _accountController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.addBank,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.bank,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                BlocBuilder<AddBankPaymentBloc, AddBankPaymentState>(
                  builder: (context, state) {
                    BankItem? selectedItem = state.bankItem;
                    return DropdownButtonHideUnderline(
                      child: DropdownButton2(
                        customButton: Container(
                          height: 40,
                          width: double.maxFinite,
                          padding: EdgeInsets.symmetric(
                            vertical: UISizes.height.h4,
                            horizontal: UISizes.width.w8,
                          ),
                          decoration: BoxDecoration(
                            color: UIColors.white,
                            borderRadius:
                                BorderRadius.circular(UISizes.square.r8),
                          ),
                          child: Row(
                            children: [
                              if (selectedItem != null) ...[
                                Image.asset(
                                  selectedItem.icon,
                                  width: UISizes.square.r24,
                                  height: UISizes.square.r24,
                                ),
                                SizedBox(width: UISizes.width.w8),
                                Expanded(
                                  child: UIText(
                                    title: selectedItem.title.toUpperCase(),
                                    titleSize: UISizes.font.sp14,
                                  ),
                                ),
                              ] else ...[
                                Expanded(
                                  child: UIText(
                                    title: '-',
                                    titleSize: UISizes.font.sp14,
                                  ),
                                ),
                              ],
                              RotatedBox(
                                quarterTurns: 1,
                                child: Container(
                                  width: UISizes.square.r24,
                                  height: UISizes.square.r24,
                                  padding: EdgeInsets.all(UISizes.square.r4),
                                  child: SvgPicture.asset(
                                    UISvgs.arrowRightSvg,
                                    colorFilter: ColorFilter.mode(
                                      UIColors.text,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        items: [
                          ...BankItems.items.map(
                            (item) => DropdownMenuItem<BankItem>(
                              value: item,
                              child: BankItems.buildItem(item),
                            ),
                          ),
                        ],
                        onChanged: (BankItem? value) {
                          if (value != null) {
                            _bloc.add(SelectBankItemEvent(bankItem: value));
                          }
                        },
                        dropdownStyleData: DropdownStyleData(
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            color: UIColors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          offset: const Offset(0, -4),
                        ),
                        menuItemStyleData: MenuItemStyleData(
                          customHeights: [
                            ...List<double>.filled(BankItems.items.length, 40),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardholderName,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UITextField(
                  controller: _nameController,
                ),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardAccountNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UITextField(controller: _accountController),
              ],
            ),
            Row(
              children: [
                BlocSelector<AddBankPaymentBloc, AddBankPaymentState, bool>(
                  selector: (state) => state.isDefault,
                  builder: (_, isDefault) {
                    return CustomSwitch(
                      value: isDefault,
                      onChanged: (newValue) {
                        // Handle switch change
                        _bloc.add(SelectBankDefaultEvent(isDefault: newValue));
                      },
                      width: UISizes.square.r40,
                      height: UISizes.square.r24,
                      activeColor: UIColors.primary,
                      inactiveColor: Colors.grey,
                    );
                  },
                ),
                SizedBox(width: UISizes.square.r8),
                UIText(
                  title: context.setAsDefaultPaymentAccount,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.height.h12),
              child: UIFullFillButton(
                onPressed: _onAddNewCardRequest,
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.addNewConfirm,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onAddNewCardRequest() {
    BankItem? bankItem = _bloc.state.bankItem;
    String? name = _nameController.text.trim();
    String? account = _accountController.text.trim();

    if (bankItem == null || name.isNullOrEmpty || account.isNullOrEmpty) {
      ToastUtils.show(
        context,
        message: "Vui lòng nhập đủ thông tin.",
      );
      return;
    }

    _bloc.add(CreateNewBankPaymentEvent(
      name: name,
      account: account,
      isDefault: _bloc.state.isDefault,
      bankItem: bankItem,
      onFailure: () {
        ToastUtils.show(
          context,
          message: "Thông tin đang không chính xác. Vui lòng kiểm tra lại!",
        );
      },
      onSuccess: () {
        ToastUtils.show(
          context,
          message: "Tạo thẻ thành công.",
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
      },
    ));
  }
}

class BankItem {
  const BankItem({
    required this.title,
    required this.icon,
  });

  final String title;
  final String icon;
}

class BankItems {
  static final vietcombank = BankItem(
    title: PaymentBankType.vietcombank.name,
    icon: UIImages.vietcombank,
  );
  static final vietinbank = BankItem(
    title: PaymentBankType.vietinbank.name,
    icon: UIImages.vietinbank,
  );
  static final vib = BankItem(
    title: PaymentBankType.vib.name,
    icon: UIImages.vib,
  );
  static final techcombank = BankItem(
    title: PaymentBankType.techcombank.name,
    icon: UIImages.techcombank,
  );
  static final bidv = BankItem(
    title: PaymentBankType.bidv.name,
    icon: UIImages.bidv,
  );

  static List<BankItem> get items => [
        vietcombank,
        vietinbank,
        vib,
        techcombank,
        bidv,
      ];

  static Widget buildItem(BankItem item) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Image.asset(
          item.icon,
          width: UISizes.square.r24,
          height: UISizes.square.r24,
        ),
        SizedBox(width: UISizes.width.w8),
        Expanded(
          child: UIText(
            title: item.title.toUpperCase(),
            titleSize: UISizes.font.sp14,
          ),
        ),
      ],
    );
  }
}
