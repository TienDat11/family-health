import 'package:intl/intl.dart';

class MoneyUtils {
  static String getServiceMoney({required int price, required int discount}) {
    final formattedNumber =
        NumberFormat("#,###").format(price * (100 - discount) ~/ 100);
    return formattedNumber;
  }

  static int getTotalServiceMoney({
    required int price,
    required int discount,
    required int amount,
  }) {
    return price * (100 - discount) ~/ 100 * amount;
  }
}
