class NotificationListRequest {
  final int? limit;
  final int? offset;
  final bool? isReaded;
  final String? role;
  final String? search;

  const NotificationListRequest({
    this.limit,
    this.offset,
    this.isReaded,
    this.role,
    this.search,
  });

  NotificationListRequest copyWith({
    int? limit,
    int? offset,
    bool? isReaded,
    String? role,
    String? search,
  }) {
    return NotificationListRequest(
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
      isReaded: isReaded ?? this.isReaded,
      role: role ?? this.role,
      search: search ?? this.search,
    );
  }

  Map<String, dynamic> toQueryParameters() {
    final query = <String, dynamic>{};
    if (limit != null) query['limit'] = limit;
    if (offset != null) query['offset'] = offset;
    if (isReaded != null) query['isReaded'] = isReaded;
    if (role != null && role!.isNotEmpty) query['role'] = role;
    if (search != null && search!.isNotEmpty) query['search'] = search;
    return query;
  }
}
