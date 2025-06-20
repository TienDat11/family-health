import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';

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
  final String uuId;
  final bool isFavourite;
  final ClientEntity user;
  final ServiceEntity? service;
  final String? expertiseTechnicianId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const FavouriteEntity({
    required this.id,
    required this.uuId,
    required this.isFavourite,
    required this.user,
    required this.service,
    this.expertiseTechnicianId,
    required this.createdAt,
    required this.updatedAt,
  });
}


