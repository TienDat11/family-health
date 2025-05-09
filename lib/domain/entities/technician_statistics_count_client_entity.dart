class TechnicianStatisticsCountClientEntity {
  final int currentTotalClient;
  final int previousTotalClient;
  final int percentChangeValue;
  final PercentChangeDisplayEntity percentChangeDisplay;

  TechnicianStatisticsCountClientEntity({
    required this.currentTotalClient,
    required this.previousTotalClient,
    required this.percentChangeValue,
    required this.percentChangeDisplay,
  });
}

class PercentChangeDisplayEntity {
  final String value;
  final String color;

  PercentChangeDisplayEntity({
    required this.value,
    required this.color,
  });
}
