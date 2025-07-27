class UpgradeAccountBody {
  final String userId;
  final int amount;
  final String? bankId;
  final String? walletId;
  final String packageId;

  UpgradeAccountBody({
    required this.userId,
    required this.amount,
    this.bankId,
    this.walletId,
    required this.packageId,
  });

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "amount": amount,
      "bankId": bankId,
      "walletId": walletId,
      "accountUpgradeId": packageId
    };
  }
}
