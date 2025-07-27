enum UpgradePackageType { month, year }

class UpgradeAccountEntity {
  final String id;
  final String title;
  final int currency;
  final bool isPropose;
  final UpgradePackageType type;
  final List<String> cons;

  UpgradeAccountEntity({
    required this.id,
    required this.title,
    required this.currency,
    required this.isPropose,
    required this.type,
    required this.cons,
  });
}
