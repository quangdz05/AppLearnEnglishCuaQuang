import 'package:flashcard_eng/features/profile/domain/entities/profile_overview.dart';
import 'package:flashcard_eng/features/profile/domain/repositories/profile_repository.dart';

class GetProfileOverview {
  const GetProfileOverview(this._repository);

  final ProfileRepository _repository;

  Future<ProfileOverview> call() {
    return _repository.getProfile();
  }
}
