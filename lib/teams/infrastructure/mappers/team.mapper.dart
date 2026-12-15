import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/team.entity.dart';

Team teamFromJson(Json json) => Team(
  id: json['id'] as int,
  name: json['name'] as String,
  image: json['image'] as String?,
  isImageSquare: json['isImageSquare'] as bool? ?? false,
  countryId: json['countryId'] as int? ?? 0,
  countryName: (json['country'] as Json?)?['name'] as String? ?? '',
);
