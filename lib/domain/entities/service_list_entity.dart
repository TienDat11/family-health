class ServiceListEntity {
  final String id;
  final String? thumbnail;
  final String title;
  final String price;
  final int numOfUsed;
  final double rating;

  ServiceListEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    required this.price,
    required this.numOfUsed,
    required this.rating,
  });
}

enum ServiceListType {
  half,
  full,
}

class ServiceListRowEntity {
  final ServiceListType type;
  final ServiceListEntity first;
  final ServiceListEntity? second;

  ServiceListRowEntity({
    required this.type,
    required this.first,
    this.second,
  });
}
