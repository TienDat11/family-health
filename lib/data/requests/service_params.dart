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
