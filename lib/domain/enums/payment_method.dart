enum PaymentMethod {
  cash,
  familyHealthWallet,
  momo,
  credit,
  techcombank,
}

enum PaymentBankType {
  vietinbank("VIETINBANK"),
  vietcombank("VIETCOMBANK"),
  techcombank("TECHCOMBANK"),
  bidv("BIDV"),
  vib("VIB");

  final String value;
  const PaymentBankType(this.value);
}

enum PaymentCreditMethod { visa, masterCard, jcb }

enum PaymentBankMethod { techcombank, viettinbank }

enum VoucherType {
  discount,
  lucky,
  preorder,
  free,
  exchangeVouchers,
  point,
}
