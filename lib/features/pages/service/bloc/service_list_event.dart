part of 'service_list_bloc.dart';

sealed class ServiceListEvent extends BaseEvent {}

class ServiceListInitialize extends ServiceListEvent {}

class ComboPackageListRefresh extends ServiceListEvent {}

class SinglePackageListRefresh extends ServiceListEvent {}

class LoadMoreSinglePackageList extends ServiceListEvent {}

class LoadMoreComboPackageList extends ServiceListEvent {}
