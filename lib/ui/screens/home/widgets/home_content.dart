import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/songs/song.dart';
import '../../../states/settings_state.dart';
import '../../../theme/theme.dart';
import '../view_model/home_view_model.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();
    final settingsState = context.read<AppSettingsState>();

    return Container(
      color: settingsState.theme.backgroundColor,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Center(child: Text("Home", style: AppTextStyles.heading)),
            const SizedBox(height: 24),

            // --- Recent Songs Section ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text("Your recent songs", style: AppTextStyles.body),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: viewModel.recentSongs.length,
              itemBuilder: (context, index) {
                final song = viewModel.recentSongs[index];
                return HomeSongTile(
                  song: song,
                  isPlaying: viewModel.isPlaying(song),
                  onTap: () => viewModel.play(song),
                  onStop: () => viewModel.stop(),
                );
              },
            ),

            const SizedBox(height: 24),

            // --- Recommended Songs Section ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text("You might also like", style: AppTextStyles.body),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: viewModel.recommendedSongs.length,
              itemBuilder: (context, index) {
                final song = viewModel.recommendedSongs[index];
                return HomeSongTile(
                  song: song,
                  isPlaying: viewModel.isPlaying(song),
                  onTap: () => viewModel.play(song),
                  onStop: () => viewModel.stop(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class HomeSongTile extends StatelessWidget {
  const HomeSongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
    required this.onStop,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: isPlaying
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("playing", style: TextStyle(color: Colors.pink)),
                const SizedBox(width: 8),
                OutlinedButton(onPressed: onStop, child: const Text("STOP")),
              ],
            )
          : null,
    );
  }
}
