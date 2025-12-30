import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../presentation/providers/providers.dart';
import '../../data/models/models.dart';
import 'package:isar/isar.dart';

class MyPlaylistsScreen extends ConsumerWidget {
  const MyPlaylistsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text("Listelerim")),
      body: StreamBuilder<List<Playlist>>(
        stream: db.isar.playlists.where().watch(fireImmediately: true),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          
          final playlists = snapshot.data!;
          if (playlists.isEmpty) {
            return const Center(child: Text("Henüz bir listen yok."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: playlists.length,
            itemBuilder: (context, index) {
              final playlist = playlists[index];
              return Card(
                child: ListTile(
                  title: Text(playlist.title),
                  subtitle: Text("${playlist.steps.length} Adım"),
                  trailing: const Icon(Icons.play_arrow_rounded, color: AppTheme.emeraldGreen),
                  onTap: () {
                    // Paketi başlat
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Yeni liste oluşturma ekranı
        },
        label: const Text("Yeni Liste"),
        icon: const Icon(Icons.add),
        backgroundColor: AppTheme.emeraldGreen,
      ),
    );
  }
}
