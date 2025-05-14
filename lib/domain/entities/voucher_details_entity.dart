class VoucherDetailsEntity {
  final String id;
  final String code;
  final String name;
  final int percent;
  final int quantity;
  final String objectOfUse;
  final bool isCumulative;
  final bool isChangeByPoint;
  final bool isLocked;
  final int point;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;
  final String type;
  final String image;
  final int amount;

  const VoucherDetailsEntity({
    required this.id,
    required this.code,
    required this.name,
    required this.percent,
    required this.quantity,
    required this.objectOfUse,
    required this.isCumulative,
    required this.isChangeByPoint,
    required this.isLocked,
    required this.point,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
    required this.type,
    required this.image,
    required this.amount,
  });
}
