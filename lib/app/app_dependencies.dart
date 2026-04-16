import 'package:flashcard_eng/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:flashcard_eng/features/profile/domain/repositories/profile_repository.dart';

class AppDependencies {
  const AppDependencies({
    required this.profileRepository,
  });

  final ProfileRepository profileRepository;

  factory AppDependencies.create() {
    return AppDependencies(profileRepository: ProfileRepositoryImpl());
  }
}
