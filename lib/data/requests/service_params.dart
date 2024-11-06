class ServiceParams {
  final int page;
  final int perPage;
  final int limited;

  ServiceParams({
    required this.page,
    required this.limited,
    this.perPage = 10,
  });

  Map<String, dynamic> toJson() {
    return {
      "limit": limited,
      "offset": (page - 1) * perPage,
    };
  }
}
