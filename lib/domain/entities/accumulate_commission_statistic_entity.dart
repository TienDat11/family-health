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

AccumulateCommissionStatisticEntity mockAccumulateCommissionStatistic() {
  return AccumulateCommissionStatisticEntity(
    amount: 1000000,
    countStatusSuccess: 120,
    countStatusProcessing: 15,
    countStatusFailed: 5,
    countClient: 80,
    countTechnician: 40,
    rateStatusSuccess: 0.85,
    rateStatusProcessing: 0.10,
    rateStatusFailed: 0.05,
    rateClient_1_99: '60%',
    rateClient_100_249: '30%',
    rateClient_250_plus: '10%',
  );
}
