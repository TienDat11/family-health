import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

part 'ui_technician_half_item.dart';
part 'ui_technician_full_item.dart';

typedef OnTechnicianDetailPressed = void Function();
typedef OnSelectedPressed = void Function(dynamic);
typedef OnDeleteFavoriteItemClick = void Function();
typedef OnAddFavoriteItemClick = void Function();
