class PromotionEntity {
  final String id;
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;
  final String background;
  final List<String> listContentDescriptions;

  PromotionEntity({
    required this.id,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.isActive,
    required this.background,
    required this.listContentDescriptions,
  });
}
