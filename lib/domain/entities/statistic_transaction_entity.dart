class StatusDisplayEntity {
  final double percent;
  final String color;

  StatusDisplayEntity({
    required this.percent,
    required this.color,
  });
}

class StatisticTransactionEntity {
  final int numOfProcessing;
  final int numOfSuccess;
  final int numOfFailed;
  final StatusDisplayEntity success;
  final StatusDisplayEntity failed;
  final StatusDisplayEntity process;

  StatisticTransactionEntity({
    required this.numOfProcessing,
    required this.numOfSuccess,
    required this.numOfFailed,
    required this.success,
    required this.failed,
    required this.process,
  });
}
