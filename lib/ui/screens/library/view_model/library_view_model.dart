import 'package:flutter/material.dart';
import 'package:week7_project/data/repositories/songs/song_repository.dart';
import 'package:week7_project/model/songs/song.dart';
import 'package:week7_project/ui/states/player_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final PlayerState _playerState;

  List<Song> _songs = [];

  LibraryViewModel({
    required SongRepository songRepository,
    required PlayerState playerState,
  }) : _songRepository = songRepository,
       _playerState = playerState {
    _playerState.addListener(notifyListeners);
  }

  List<Song> get songs => _songs;

  Song? get currentSong => _playerState.currentSong;

  bool isPlaying(Song song) => _playerState.currentSong == song;

  void init() {
    _songs = _songRepository.fetchSongs();
    notifyListeners();
  }

  void play(Song song) {
    _playerState.start(song);
  }

  void stop() {
    _playerState.stop();
  }

  @override
  void dispose() {
    _playerState.removeListener(notifyListeners);
    super.dispose();
  }
}
