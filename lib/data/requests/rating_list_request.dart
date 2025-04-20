class RatingListRequest {
  final int? page;
  final int? limit;
  final String? search;

  RatingListRequest({
    this.page,
    this.limit,
    this.search
  });

  Map<String, dynamic> toJson() {
    return {
      if(page != null) 'page': page,
      if(limit != null) 'limit' : page,
      if(search != null) "search" : search,
    };
  }
}