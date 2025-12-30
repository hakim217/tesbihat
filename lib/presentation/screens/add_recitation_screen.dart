import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/audio/recording_service.dart';
import '../../presentation/providers/providers.dart';
import '../../data/models/models.dart';
import 'package:isar/isar.dart';

class AddRecitationScreen extends ConsumerStatefulWidget {
  const AddRecitationScreen({super.key});

  @override
  ConsumerState<AddRecitationScreen> createState() => _AddRecitationScreenState();
}

class _AddRecitationScreenState extends ConsumerState<AddRecitationScreen> {
  final _titleController = TextEditingController();
  final _recordingService = RecordingService();
  bool _isRecording = false;
  String? _lastPath;

  Future<void> _saveToDb() async {
    if (_titleController.text.isEmpty || _lastPath == null) return;

    final db = ref.read(databaseProvider);
    
    await db.isar.writeTxn(() async {
      final item = RecitationItem()
        ..title = _titleController.text
        ..type = "sure"
        ..createdAt = DateTime.now();
      
      final itemId = await db.isar.recitationItems.put(item);

      final recording = Recording()
        ..itemId = itemId
        ..profileId = 1
        ..filePath = _lastPath!
        ..durationMs = 0
        ..createdAt = DateTime.now();
      
      await db.isar.recordings.put(recording);
    });

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Yeni Kayıt")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "Tesbihat / Sure Adı",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
                fillColor: AppTheme.softSage.withOpacity(0.3),
              ),
            ),
            const Spacer(),
            Center(
              child: GestureDetector(
                onTap: () async {
                  if (_isRecording) {
                    await _recordingService.stopRecording();
                    setState(() => _isRecording = false);
                  } else {
                    final path = await _recordingService.startRecording();
                    if (path != null) {
                      setState(() {
                        _isRecording = true;
                        _lastPath = path;
                      });
                    }
                  }
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: _isRecording ? Colors.red : AppTheme.emeraldGreen,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (_isRecording ? Colors.red : AppTheme.emeraldGreen).withOpacity(0.3),
                        blurRadius: 30,
                        spreadRadius: 10,
                      )
                    ],
                  ),
                  child: Icon(
                    _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _isRecording ? "Kaydediliyor..." : "Başlamak için dokun",
              style: TextStyle(
                color: _isRecording ? Colors.red : AppTheme.emeraldGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _lastPath != null ? _saveToDb : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.emeraldGreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Kaydet ve Bitir"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _recordingService.dispose();
    super.dispose();
  }
}
