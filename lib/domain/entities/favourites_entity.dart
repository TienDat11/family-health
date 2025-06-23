import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';

class FavouriteCheckEntity {
  final bool isFavourite;
  final FavouriteEntity? favourites;

  const FavouriteCheckEntity({
    required this.isFavourite,
    required this.favourites,
  });
}

class FavouriteEntity {
  final String id;
  final String? uuId;
  final bool isFavourite;
  final ClientEntity user;
  final ServiceEntity? service;
  final ExpertiseTechnicianEntity? expertiseTechnicianId;
  final ComboEntity? monthComboId;
  final FavouriteType? type;
  final DateTime createdAt;
  final DateTime updatedAt;

  const FavouriteEntity({
    required this.id,
    required this.uuId,
    required this.isFavourite,
    required this.user,
    this.service,
    this.expertiseTechnicianId,
    this.monthComboId,
    this.type,
    required this.createdAt,
    required this.updatedAt,
  });
}


