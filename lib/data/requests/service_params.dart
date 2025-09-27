class ServiceParams {
  final int page;
  final int perPage;
  final int limited;

  /// Từ khoá search; backend kỳ vọng key "search"
  /// (nếu backend của bạn dùng "searchFields", đổi key ở toJson cho khớp).
  final String? search;

  ServiceParams({
    required this.page,
    required this.limited,
    this.perPage = 10,
    this.search,
  });

  ServiceParams copyWith({
    int? page,
    int? perPage,
    int? limited,
    String? search,
    bool clearSearch = false,
  }) {
    return ServiceParams(
      page: page ?? this.page,
      perPage: perPage ?? this.perPage,
      limited: limited ?? this.limited,
      search: clearSearch ? null : (search ?? this.search),
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      "limit": limited,
      "offset": (page - 1) * perPage,
    };

    if ((search ?? '').trim().isNotEmpty) {
      map["search"] = search!.trim();
    }

    return map;
  }
}

class RegistrationServiceItemParams {
  final String? serviceTypeComboPackageId;
  final String? serviceId;

  RegistrationServiceItemParams({
    this.serviceTypeComboPackageId,
    this.serviceId,
  });

  Map<String, dynamic> toJson() {
    return {
      "serviceTypeComboPackageId": serviceTypeComboPackageId,
      "serviceId": serviceId,
    };
  }
}

class RegistrationServiceParams {
  final String id;
  final List<RegistrationServiceItemParams> items;

  RegistrationServiceParams({
    required this.id,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      "technicianId": id,
      "listServiceTypeTechnician": items.map((e) => e.toJson()).toList(),
    };
  }
}

class UpdateRegistrationServiceParams {
  final String id;
  final List<RegistrationServiceItemParams> items;

  UpdateRegistrationServiceParams({
    required this.id,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      "technicianId": id,
      "listServiceTypeTechnicianNew": items.map((e) => e.toJson()).toList(),
    };
  }
}
