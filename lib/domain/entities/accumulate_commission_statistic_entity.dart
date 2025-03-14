class AccumulateCommissionStatisticEntity {
  final int amount;
  final int countStatusSuccess;
  final int countStatusProcessing;
  final int countStatusFailed;
  final int countClient;
  final int countTechnician;
  final double rateStatusSuccess;
  final double rateStatusProcessing;
  final double rateStatusFailed;
  final String rateClient_1_99;
  final String rateClient_100_249;
  final String rateClient_250_plus;

  AccumulateCommissionStatisticEntity({
    required this.amount,
    required this.countStatusSuccess,
    required this.countStatusProcessing,
    required this.countStatusFailed,
    required this.countClient,
    required this.countTechnician,
    required this.rateStatusSuccess,
    required this.rateStatusProcessing,
    required this.rateStatusFailed,
    required this.rateClient_1_99,
    required this.rateClient_100_249,
    required this.rateClient_250_plus,
  });
}
