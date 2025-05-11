class CreateUserBankParams {
  final String bankName;
  final String ownerName;
  final String bankAccount;
  final bool isDefault;

  CreateUserBankParams({
    required this.bankName,
    required this.ownerName,
    required this.bankAccount,
    required this.isDefault,
  });

  Map<String, dynamic> toJson() {
    return {
      "type": "bank",
      "bankName": bankName,
      "ownerName": ownerName,
      "numberAccount": bankAccount,
      "numberCard": "",
      "phone": "",
      "cccdNumber": "",
      "ccvCode": "",
      "expireTime": "",
      "isAccountPaymentDefault": isDefault
    };
  }
}
