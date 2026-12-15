import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/position.entity.dart';
import '../entities/prediction.entity.dart';

abstract interface class PredictionRepository {
  /// Mis pronósticos; `request.id` es el grupo.
  Future<PagedResult<Prediction>> getPage(PageRequest request);
  Future<Prediction> getById(int id);
  Future<void> update(Prediction prediction);

  /// De todos los miembros: `request.id` grupo, `request.id2` partido.
  Future<PagedResult<Prediction>> getByMatch(PageRequest request);

  /// Partidos con marcador de un miembro: `request.id` y `request.email`.
  Future<PagedResult<Prediction>> getBalance(PageRequest request);
  Future<PagedResult<Position>> getPositions(PageRequest request);
}
