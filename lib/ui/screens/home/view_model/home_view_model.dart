import 'package:flutter/foundation.dart';
import 'package:week7_project/data/repositories/songs/song_repository.dart';
import 'package:week7_project/data/repositories/user_history/user_history_repository.dart';
import 'package:week7_project/ui/states/player_state.dart';

import '../../../../model/songs/song.dart';

class HomeViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final UserHistoryRepository _userHistoryRepository;
  final PlayerState _playerState;

  List<Song> _recentSongs = [];
  List<Song> _recommendedSongs = [];

  HomeViewModel({
    required SongRepository songRepository,
    required UserHistoryRepository userHistoryRepository,
    required PlayerState playerState,
  }) : _songRepository = songRepository,
       _userHistoryRepository = userHistoryRepository,
       _playerState = playerState {
    _playerState.addListener(notifyListeners);
  }

  // Getters for the recent and recommended songs
  List<Song> get recentSongs => _recentSongs;
  List<Song> get recommendedSongs => _recommendedSongs;

  Song? get currentSong => _playerState.currentSong;
  bool isPlaying(Song song) => _playerState.currentSong == song;

  void init() {
    final allSongs = _songRepository.fetchSongs();
    final recentSongIds = _userHistoryRepository.fetchRecentSongIds();

    _recentSongs = recentSongIds
        .map((id) => _songRepository.fetchSongById(id))
        .whereType<Song>()
        .toList();

    _recommendedSongs = allSongs
        .where((song) => !recentSongIds.contains(song.id))
        .toList();

    notifyListeners();
  }

  void play(Song song) => _playerState.start(song);
  void stop() => _playerState.stop();

  @override
  void dispose() {
    _playerState.removeListener(notifyListeners);
    super.dispose();
  }
}
