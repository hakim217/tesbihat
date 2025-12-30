import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../presentation/providers/providers.dart';
import '../../data/models/models.dart';
import 'package:isar/isar.dart';

class PreparedPackagesScreen extends ConsumerWidget {
  const PreparedPackagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text("Hayırlı Tesbihatlar")),
      body: StreamBuilder<List<Playlist>>(
        stream: db.isar.playlists.where().watch(fireImmediately: true),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          
          final packages = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: packages.length,
            itemBuilder: (context, index) {
              final package = packages[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    title: Text(
                      package.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text(package.description ?? ""),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    leading: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.softSage,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.auto_awesome_rounded, color: AppTheme.emeraldGreen),
                    ),
                    onTap: () {
                      // Paket detayına gitme veya çalma mantığı
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
