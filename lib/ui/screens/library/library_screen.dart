import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/songs/song_repository.dart';
import '../../states/player_state.dart';
import 'view_model/library_view_model.dart';
import 'widgets/library_content.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1- Read the globbal song repository
    final SongRepository songRepository = context.read<SongRepository>();
    final PlayerState playerState = context.read<PlayerState>();

    final viewModel = LibraryViewModel(
      songRepository: songRepository,
      playerState: playerState,
    );
    viewModel.init();

    return ChangeNotifierProvider<LibraryViewModel>.value(
      value: viewModel,
      child: const LibraryContent(),
    );
  }
}
