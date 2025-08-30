part of 'technician_review_management_bloc.dart';

class TechnicianReviewState extends BaseBlocState {
  final int totalRatings;
  final double averageRating;
  final List<ServiceComboDetailRatingCountEntity> ratingCounts;
  final List<RatingEntity> reviews;
  final int? selectedStarFilter;
  final bool isExpanded;
  final DateTime? filterDate;
  final int? filterStar;
  final String? filterResponseStatus;
  final bool isLoadingList;

  TechnicianReviewState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.totalRatings = 0,
    this.averageRating = 0.0,
    this.ratingCounts = const [],
    this.reviews = const [],
    this.selectedStarFilter,
    this.isExpanded = false,
    this.filterDate,
    this.filterStar,
    this.filterResponseStatus,
    this.isLoadingList = false,
  });

  factory TechnicianReviewState.initialize() {
    return TechnicianReviewState(isInitialLoading: true);
  }

  TechnicianReviewState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    int? totalRatings,
    double? averageRating,
    List<ServiceComboDetailRatingCountEntity>? ratingCounts,
    List<RatingEntity>? reviews,
    int? selectedStarFilter,
    bool? isExpanded,
    DateTime? filterDate,
    int? filterStar,
    String? filterResponseStatus,
    bool? isLoadingList,
  }) {
    return TechnicianReviewState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      totalRatings: totalRatings ?? this.totalRatings,
      averageRating: averageRating ?? this.averageRating,
      ratingCounts: ratingCounts ?? this.ratingCounts,
      reviews: reviews ?? this.reviews,
      selectedStarFilter: selectedStarFilter ?? this.selectedStarFilter,
      isExpanded: isExpanded ?? this.isExpanded,
      filterDate: filterDate ?? this.filterDate,
      filterStar: filterStar ?? this.filterStar,
      filterResponseStatus: filterResponseStatus ?? this.filterResponseStatus,
      isLoadingList: isLoadingList ?? this.isLoadingList,
    );
  }
}
