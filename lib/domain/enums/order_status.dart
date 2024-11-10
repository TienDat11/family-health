enum OrderStatus {
  all(""),
  ordered("waitConfirm"),
  received("isPrepare"),
  progress("inProgress"),
  completed("complete"),
  cancelled("canceled"),
  reviewed("review");

  const OrderStatus(this.value);

  final String value;
}
