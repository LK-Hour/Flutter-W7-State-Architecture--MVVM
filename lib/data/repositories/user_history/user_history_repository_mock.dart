import 'package:week7_project/data/repositories/user_history/user_history_repository.dart';

class UserHistoryRepositoryMock implements UserHistoryRepository {
  @override
  List<String> fetchRecentSongIds() {
    return ['404', '200', '403', '500'];
  }
}
