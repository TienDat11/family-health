part of 'dialogs.dart';

class AddressDialogReloadDelegate implements PaymentAddressAddDialogDelegate {
  final VoidCallback _reload;

  AddressDialogReloadDelegate(this._reload);

  @override
  void onReload() => _reload();
}

void showFirstTimeAddressDialog(
    BuildContext context, {
      required VoidCallback onReload,
    }) {
  PaymentAddressFirstTimeDialog()
    ..initialize(context: context)
    ..delegate = AddressDialogReloadDelegate(onReload)
    ..show();
}
