import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../data/models/models.dart';

class DatabaseService {
  late Isar isar;

  Future<void> init() async {
    final schemas = [ProfileSchema, RecitationItemSchema, RecordingSchema, PlaylistSchema, PlayHistorySchema];
    
    if (kIsWeb) {
      // Isar 3.x web için de directory parametresi isteyebilir
      isar = await Isar.open(schemas, directory: '');
    } else {
      final dir = await getApplicationDocumentsDirectory();
      isar = await Isar.open(schemas, directory: dir.path);
    }

    if (await isar.profiles.count() == 0) {
      await _seedData();
    }
  }

  Future<void> _seedData() async {
    final defaultProfile = Profile()
      ..name = "Benim Sesim"
      ..color = "0xFF064E3B";

    final items = [
      RecitationItem()..title = "İhlas"..type = "sure"..defaultCount = 3,
      RecitationItem()..title = "Fatiha"..type = "sure"..defaultCount = 1,
      RecitationItem()..title = "Ayetel Kürsi"..type = "sure"..defaultCount = 1,
      RecitationItem()..title = "Ya Aziz"..type = "zikir"..defaultCount = 100,
    ];

    await isar.writeTxn(() async {
      await isar.profiles.put(defaultProfile);
      for (var item in items) {
        await isar.recitationItems.put(item);
      }

      final gecePaketi = Playlist()
        ..title = "Gece Tesbihatı"
        ..description = "Uykudan önce huzurlu bir bitiş"
        ..category = "Gece"
        ..steps = [
          PlaylistStep()..itemId = 1..count = 3,
          PlaylistStep()..itemId = 3..count = 1,
        ];
      await isar.playlists.put(gecePaketi);
    });
  }
}
