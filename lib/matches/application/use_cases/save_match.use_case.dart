import '../../domain/entities/match_input.entity.dart';
import '../../domain/repositories/match.repository.dart';

final class SaveMatchUseCase {
  const SaveMatchUseCase({required this.repository});

  final MatchRepository repository;

  Future<void> execute(MatchInput input) async {
    input.validate();
    await repository.save(input);
  }
}
