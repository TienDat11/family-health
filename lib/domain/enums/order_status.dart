enum OrderStatus {
  all(""),
  ordered("choXacNhan"),
  received("daXacNhan"),
  prepare("chuanBi"),
  progress("dangThucHien"),
  completed("hoanThanh"),
  cancelled("daHuy"),
  complain("complain");

  const OrderStatus(this.value);

  final String value;

  static OrderStatus fromValue(String value) {
    return OrderStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => OrderStatus.all,
    );
  }
}
