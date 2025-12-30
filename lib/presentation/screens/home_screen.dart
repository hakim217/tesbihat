import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import 'add_recitation_screen.dart';
import 'prepared_packages_screen.dart';
import 'statistics_screen.dart';
import 'my_playlists_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tesbihat"),
        actions: [
          IconButton(
            icon: const Icon(Icons.insights_rounded, color: AppTheme.emeraldGreen),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const StatisticsScreen()));
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(
                "Kendi sesinden huzura yolculuk",
                style: TextStyle(color: Colors.grey[600], fontSize: 16),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: ListView(
                  children: [
                    _buildHomeCard(
                      context,
                      title: "Tesbihat Ekle",
                      subtitle: "Yeni sure veya zikir kaydet",
                      icon: Icons.mic_rounded,
                      color: AppTheme.emeraldGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AddRecitationScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildHomeCard(
                      context,
                      title: "Hayırlı Tesbihatlar",
                      subtitle: "Örnek paketleri keşfet",
                      icon: Icons.auto_awesome_rounded,
                      color: AppTheme.sageGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PreparedPackagesScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildHomeCard(
                      context,
                      title: "Listelerim",
                      subtitle: "Kendi oluşturduğun paketler",
                      icon: Icons.list_alt_rounded,
                      color: AppTheme.softSage,
                      textColor: AppTheme.emeraldGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MyPlaylistsScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomeCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    Color? textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: textColor ?? Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: (textColor ?? Colors.white).withOpacity(0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              icon,
              size: 40,
              color: (textColor ?? Colors.white).withOpacity(0.4),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 500.ms).slideX(begin: 0.1),
    );
  }
}
