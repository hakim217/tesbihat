import 'package:just_audio/just_audio.dart';
import 'dart:async';

class PlaybackService {
  final _player = AudioPlayer();
  
  // Mevcut ilerleme için stream'ler
  final _countController = StreamController<int>.broadcast();
  Stream<int> get currentStepCount => _countController.stream;

  Future<void> playPackage(List<Map<String, dynamic>> steps) async {
    for (var step in steps) {
      final String path = step['path'];
      final int targetCount = step['count'];
      final int gapMs = step['gapMs'] ?? 0;

      for (var i = 1; i <= targetCount; i++) {
        _countController.add(i);
        await _player.setFilePath(path);
        await _player.play();
        
        // Çalma bitene kadar bekle
        await _player.processingStateStream.firstWhere((state) => state == ProcessingState.completed);
        
        if (i < targetCount && gapMs > 0) {
          await Future.delayed(Duration(milliseconds: gapMs));
        }
      }
    }
  }

  Future<void> pause() async => await _player.pause();
  Future<void> resume() async => await _player.play();
  Future<void> stop() async => await _player.stop();
  Future<void> setSpeed(double speed) async => await _player.setSpeed(speed);

  void dispose() {
    _player.dispose();
    _countController.close();
  }
}
