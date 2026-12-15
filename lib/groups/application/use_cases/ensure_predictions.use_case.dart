import '../../domain/repositories/group.repository.dart';

final class EnsurePredictionsUseCase {
  const EnsurePredictionsUseCase({required this.repository});

  final GroupRepository repository;

  Future<void> execute(int groupId) => repository.ensurePredictions(groupId);
}
