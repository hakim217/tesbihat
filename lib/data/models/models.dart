import 'package:isar/isar.dart';

part 'models.g.dart';

@collection
class Profile {
  Id id = Isar.autoIncrement;
  late String name;
  late String color;
  String? icon;
}

@collection
class RecitationItem {
  Id id = Isar.autoIncrement;
  late String title;
  late String type; // 'sure' veya 'zikir'
  String? category;
  int? defaultCount;
  DateTime createdAt = DateTime.now();
}

@collection
class Recording {
  Id id = Isar.autoIncrement;
  late int itemId;
  late int profileId;
  late String filePath;
  late int durationMs;
  DateTime createdAt = DateTime.now();
}

@embedded
class PlaylistStep {
  int? itemId;
  int? count;
  int? gapMs;
  bool? vibrate = true;
}

@collection
class Playlist {
  Id id = Isar.autoIncrement;
  late String title;
  String? description;
  String? category;
  int? preferredProfileId;
  List<PlaylistStep> steps = [];
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();
}

@collection
class PlayHistory {
  Id id = Isar.autoIncrement;
  late int playlistId;
  late DateTime startedAt;
  DateTime? endedAt;
  bool completed = false;
  int totalRepetitions = 0;
}
