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

  // Method to parse a string into an OrderStatus
  static OrderStatus fromValue(String value) {
    return OrderStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => OrderStatus.cancelled,
    );
  }
}
