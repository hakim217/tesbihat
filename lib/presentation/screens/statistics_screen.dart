import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("İstatistiklerim")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildStatSummaryCard(),
            const SizedBox(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Bu Haftaki İlerleme",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            const SizedBox(height: 16),
            _buildWeeklyChart(),
            const Spacer(),
            _buildMotivationalQuote(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.emeraldGreen, AppTheme.sageGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("Toplam Saç", "1,240"),
          Container(width: 1, height: 40, color: Colors.white24),
          _buildStatItem("Bu Hafta", "320"),
          Container(width: 1, height: 40, color: Colors.white24),
          _buildStatItem("Seri (Gün)", "5"),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _buildWeeklyChart() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppTheme.softSage.withOpacity(0.3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Center(child: Text("Haftalık Grafik Gelecek")),
    );
  }

  Widget _buildMotivationalQuote() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.softSage),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "\"Kalpler ancak Allah'ı anmakla huzur bulur.\"",
        textAlign: TextAlign.center,
        style: TextStyle(fontStyle: FontStyle.italic, color: AppTheme.emeraldGreen),
      ),
    );
  }
}
