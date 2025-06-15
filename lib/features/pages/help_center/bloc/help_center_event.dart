part of 'help_center_bloc.dart';

sealed class HelpCenterEvent extends BaseEvent {}

class FetchFaqsEvent extends HelpCenterEvent {}

class ChangeFaqCategoryEvent extends HelpCenterEvent {
  final String categoryId;

  ChangeFaqCategoryEvent({required this.categoryId});
}
