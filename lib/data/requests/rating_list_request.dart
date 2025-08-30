class RatingListRequest {
  final int? page;
  final int? limit;
  final String? search;

  final String? date;
  final String? star;
  final String? responseStatus;

  const RatingListRequest({
    this.page,
    this.limit,
    this.search,
    this.date,
    this.star,
    this.responseStatus,
  });

  factory RatingListRequest.fromFilters({
    DateTime? date,
    int? star,
    String? responseStatus,
    String? search,
    int? page,
    int? limit,
  }) {
    return RatingListRequest(
      page: page,
      limit: limit,
      search: search,
      date: date != null ? _formatYMD(date) : null,
      star: star?.toString(),
      responseStatus: responseStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (page != null) 'page': page,
      if (limit != null) 'limit': limit,
      if (search != null && search!.isNotEmpty) 'search': search,
      if (date != null) 'date': date,
      if (star != null) 'star': star,
      if (responseStatus != null) 'responseStatus': responseStatus,
    };
  }

  static String _formatYMD(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  RatingListRequest copyWith({
    int? page,
    int? limit,
    String? search,
    String? date,
    String? star,
    String? responseStatus,
  }) {
    return RatingListRequest(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      search: search ?? this.search,
      date: date ?? this.date,
      star: star ?? this.star,
      responseStatus: responseStatus ?? this.responseStatus,
    );
  }
}
