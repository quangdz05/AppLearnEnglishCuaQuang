import 'package:flashcard_eng/features/profile/domain/entities/profile_overview.dart';

abstract class ProfileRepository {
  Future<ProfileOverview> getProfile();
}
