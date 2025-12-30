import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/database_service.dart';

final databaseProvider = Provider<DatabaseService>((ref) => DatabaseService());

final isarInitProvider = FutureProvider<void>((ref) async {
  final db = ref.read(databaseProvider);
  await db.init();
});
