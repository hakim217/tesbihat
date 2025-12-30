import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class RecordingService {
  final _record = AudioRecorder();

  Future<String?> startRecording() async {
    try {
      if (await _record.hasPermission()) {
        String filePath;
        
        if (kIsWeb) {
          // Web'de tarayıcı hafızasını kullanır
          filePath = 'blob:recording.m4a'; 
        } else {
          final dir = await getApplicationDocumentsDirectory();
          filePath = p.join(dir.path, 'recordings', '${const Uuid().v4()}.m4a');
        }

        const config = RecordConfig();
        await _record.start(config, path: filePath);
        return filePath;
      }
    } catch (e) {
      print('Recording error: $e');
    }
    return null;
  }

  Future<void> stopRecording() async {
    await _record.stop();
  }

  Future<void> dispose() async {
    await _record.dispose();
  }
}
