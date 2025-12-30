import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/audio/playback_service.dart';

class PlayerScreen extends StatefulWidget {
  final String playlistTitle;
  final List<Map<String, dynamic>> steps;

  const PlayerScreen({
    super.key,
    required this.playlistTitle,
    required this.steps,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  final _playbackService = PlaybackService();
  int _currentStepIndex = 0;
  int _currentIteration = 0;
  bool _isPlaying = true;
  double _playbackSpeed = 1.0;

  @override
  void initState() {
    super.initState();
    _startPlayback();
  }

  void _startPlayback() async {
    // Bu sadece demo amaçlı bir akış, gerçekte playbackService içindeki stream'leri dinleyeceğiz
    await _playbackService.playPackage(widget.steps);
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = widget.steps[_currentStepIndex];

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(widget.playlistTitle),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            currentStep['title'],
            style: const TextStyle(
              color: AppTheme.emeraldGreen,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn().scale(),
          const SizedBox(height: 40),
          
          // Ana Sayaç
          Center(
            child: StreamBuilder<int>(
              stream: _playbackService.currentStepCount,
              initialData: 0,
              builder: (context, snapshot) {
                _currentIteration = snapshot.data ?? 0;
                return Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.emeraldGreen.withOpacity(0.1),
                        blurRadius: 50,
                        spreadRadius: 10,
                      )
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "$_currentIteration",
                          style: const TextStyle(
                            fontSize: 80,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.emeraldGreen,
                          ),
                        ),
                        Text(
                          "/ ${currentStep['count']}",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ).animate().shimmer(duration: 2.seconds),
          
          const SizedBox(height: 60),
          
          // Genel İlerleme Barı
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Genel İlerleme", style: TextStyle(color: Colors.grey)),
                    Text("%30", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: const LinearProgressIndicator(
                    value: 0.3,
                    minHeight: 8,
                    backgroundColor: AppTheme.softSage,
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.sageGreen),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 60),
          
          // Kontroller
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildControlButton(
                icon: Icons.speed_rounded,
                label: "${_playbackSpeed}x",
                onTap: () {
                  setState(() {
                    if (_playbackSpeed >= 2.0) _playbackSpeed = 0.5;
                    else _playbackSpeed += 0.25;
                  });
                  _playbackService.setSpeed(_playbackSpeed);
                },
              ),
              const SizedBox(width: 32),
              GestureDetector(
                onTap: () {
                  setState(() => _isPlaying = !_isPlaying);
                  if (_isPlaying) _playbackService.resume();
                  else _playbackService.pause();
                },
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: AppTheme.emeraldGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(width: 32),
              _buildControlButton(
                icon: Icons.skip_next_rounded,
                label: "Atla",
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({required IconData icon, required String label, required VoidCallback onTap}) {
    return Column(
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(icon, color: AppTheme.emeraldGreen, size: 32),
        ),
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.emeraldGreen)),
      ],
    );
  }

  @override
  void dispose() {
    _playbackService.dispose();
    super.dispose();
  }
}
